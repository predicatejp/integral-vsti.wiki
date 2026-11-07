// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only

// 左右の最大振幅を検出し、共通の減衰dBを平滑化するコンプレッサー。

#[derive(Clone, Copy, PartialEq)]
pub struct CompressorParameters {
    /// Offでは音声と時間位置をそのまま返す。
    pub enabled: bool,
    /// 圧縮を開始するレベル（dBFS）。
    pub threshold_db: f64,
    /// thresholdを超えた入力変化量と出力変化量の比。
    pub ratio: f64,
    /// 減衰dBの増加が目標差の63.2%へ到達する時間（ms）。
    pub attack_ms: f64,
    /// 減衰dBの回復が目標差の63.2%へ到達する時間（ms）。
    pub release_ms: f64,
    /// thresholdを中心とする二次soft kneeの幅（dB）。
    pub knee_db: f64,
    /// 処理音へ加える音量（dB）。
    pub makeup_db: f64,
    /// 原音0〜処理音1の線形混合量。
    pub mix: f64,
}

#[cfg_attr(test, derive(Clone))]
struct CompressorState {
    /// 適用中の操作値。係数は対応する値が変わったときだけ計算する。
    parameters: CompressorParameters,
    /// 時間係数を計算したサンプルレート。
    sample_rate: f64,
    /// 現在の減衰量（正のdB）。左右で共有する。
    reduction_db: f64,
    /// attack/releaseの1 sample残留係数。
    coefficients: [f64; 2],
    /// Makeupの線形振幅倍率。
    makeup_gain: f64,
    /// knee下端の線形振幅。無圧縮域では対数計算を省く。
    lower_gain: f64,
}

#[cfg_attr(test, derive(Clone))]
pub struct Compressor {
    /// 減衰履歴と設定から求めた係数。
    state: CompressorState,
}

impl Compressor {
    pub fn new(parameters: CompressorParameters, sample_rate: f64) -> Self {
        Self {
            state: CompressorState {
                parameters,
                sample_rate,
                reduction_db: 0.0,
                coefficients: [parameters.attack_ms, parameters.release_ms]
                    .map(|ms| coefficient(ms, sample_rate)),
                makeup_gain: (parameters.makeup_db * (std::f64::consts::LOG2_10 / 20.0)).exp2(),
                lower_gain: ((parameters.threshold_db - parameters.knee_db * 0.5)
                    * (std::f64::consts::LOG2_10 / 20.0))
                    .exp2(),
            },
        }
    }

    pub fn set_parameters(&mut self, parameters: CompressorParameters, sample_rate: f64) {
        let old = self.state.parameters;
        if parameters.attack_ms != old.attack_ms || sample_rate != self.state.sample_rate {
            self.state.coefficients[0] = coefficient(parameters.attack_ms, sample_rate);
        }
        if parameters.release_ms != old.release_ms || sample_rate != self.state.sample_rate {
            self.state.coefficients[1] = coefficient(parameters.release_ms, sample_rate);
        }
        if parameters.makeup_db != old.makeup_db {
            self.state.makeup_gain =
                (parameters.makeup_db * (std::f64::consts::LOG2_10 / 20.0)).exp2();
        }
        if parameters.threshold_db != old.threshold_db || parameters.knee_db != old.knee_db {
            self.state.lower_gain = ((parameters.threshold_db - parameters.knee_db * 0.5)
                * (std::f64::consts::LOG2_10 / 20.0))
                .exp2();
        }
        if parameters.enabled != old.enabled {
            self.reset();
        }
        self.state.parameters = parameters;
        self.state.sample_rate = sample_rate;
    }

    pub fn reset(&mut self) {
        self.state.reduction_db = 0.0;
    }

    pub fn process_sample(&mut self, input: [f64; 2]) -> [f64; 2] {
        let p = self.state.parameters;
        if !p.enabled {
            return input;
        }
        let peak = input[0].abs().max(input[1].abs());
        let target = if peak <= self.state.lower_gain {
            0.0
        } else {
            let over = ((20.0 * std::f64::consts::LOG10_E) * table_ln(peak) - p.threshold_db).max(-p.knee_db * 0.5);
            let curve = if p.knee_db > 0.0 && over < p.knee_db * 0.5 {
                (over + p.knee_db * 0.5).powi(2) / (2.0 * p.knee_db)
            } else {
                over
            };
            curve * (1.0 - 1.0 / p.ratio)
        };
        let coefficient = self.state.coefficients[usize::from(target <= self.state.reduction_db)];
        self.state.reduction_db = target + coefficient * (self.state.reduction_db - target);
        let gain = (-self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()
            * self.state.makeup_gain;
        let mixed_gain = (1.0 - p.mix) + gain * p.mix;
        input.map(|sample| sample * mixed_gain)
    }
}

fn coefficient(ms: f64, sample_rate: f64) -> f64 {
    if ms == 0.0 {
        0.0
    } else {
        (-1000.0 * std::f64::consts::LOG2_E / (ms * sample_rate)).exp2()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn parameters() -> CompressorParameters {
        CompressorParameters {
            enabled: true,
            threshold_db: -18.0,
            ratio: 4.0,
            attack_ms: 0.0,
            release_ms: 0.0,
            knee_db: 0.0,
            makeup_db: 0.0,
            mix: 1.0,
        }
    }

    #[test]
    fn static_curve_and_stereo_link_follow_the_requested_ratio() {
        let mut c = Compressor::new(parameters(), 48000.0);
        let y = c.process_sample([1.0, -0.25]);
        assert!((20.0 * y[0].log10() + 13.5).abs() < 1e-10);
        assert_eq!(y[1], y[0] * -0.25);
        let mut p = parameters();
        p.knee_db = 6.0;
        c.set_parameters(p, 48000.0);
        let x = 10.0_f64.powf(-18.0 / 20.0);
        let y = c.process_sample([x, x])[0];
        assert!((20.0 * (y / x).log10() + 0.5625).abs() < 1e-10);
    }

    #[test]
    fn time_constants_bypass_mix_and_reset_have_distinct_contracts() {
        for rate in [44100.0, 48000.0, 96000.0] {
            let mut p = parameters();
            p.attack_ms = 10.0;
            p.release_ms = 100.0;
            let mut c = Compressor::new(p, rate);
            for _ in 0..(rate * 0.01) as usize {
                c.process_sample([1.0, 0.0]);
            }
            assert!((c.state.reduction_db / 13.5 - (1.0 - (-1.0_f64).exp())).abs() < 1e-10);
            let previous = c.state.reduction_db;
            for _ in 0..(rate * 0.1) as usize {
                assert_eq!(c.process_sample([0.0; 2]), [0.0; 2]);
            }
            assert!((c.state.reduction_db / previous - (-1.0_f64).exp()).abs() < 1e-10);
            p.mix = 0.0;
            c.set_parameters(p, rate);
            assert_eq!(c.process_sample([0.7, -0.2]), [0.7, -0.2]);
            p.enabled = false;
            c.set_parameters(p, rate);
            assert_eq!(c.process_sample([2.0, -3.0]), [2.0, -3.0]);
            assert_eq!(c.state.reduction_db, 0.0);
        }
    }
}

// peakはlower_gainより大きい有限の正規数。仮数を256区間で線形補間する。
fn table_ln(x: f64) -> f64 {
    let bits = x.to_bits();
    let exponent = ((bits >> 52) & 0x7ff) as i32 - 1023;
    let index = ((bits >> 44) & 255) as usize;
    let fraction = (bits & ((1_u64 << 44) - 1)) as f64 * (1.0 / ((1_u64 << 44) as f64));
    LN_TABLE[index] + fraction * (LN_TABLE[index + 1] - LN_TABLE[index])
        + f64::from(exponent) * std::f64::consts::LN_2
}

const LN_TABLE: [f64; 257] = [
0.0,
0.003898640415657323,
0.007782140442054949,
0.011650617219975274,
0.015504186535965254,
0.019342962843130935,
0.02316705928153438,
0.026976587698202076,
0.030771658666753687,
0.034552381506659735,
0.0383188643021366,
0.04207121392068706,
0.0458095360312942,
0.049533935122276634,
0.053244514518812285,
0.056941376400138424,
0.06062462181643484,
0.06429435070539725,
0.06795066190850775,
0.07159365318700882,
0.07522342123758753,
0.07884006170777602,
0.08244366921107459,
0.08603433734180316,
0.08961215868968714,
0.09317722485418328,
0.09672962645855111,
0.10026945316367515,
0.10379679368164356,
0.10731173578908805,
0.11081436634029011,
0.11430477128005863,
0.11778303565638346,
0.12124924363286968,
0.12470347850095724,
0.12814582269193003,
0.13157635778871926,
0.13499516453750482,
0.13840232285911913,
0.14179791186025736,
0.1451820098444979,
0.14855469432313714,
0.15191604202584197,
0.15526612891112396,
0.15860503017663857,
0.16193282026931324,
0.16524957289530717,
0.16855536102980667,
0.17185025692665923,
0.17513433212784915,
0.17840765747281828,
0.18167030310763468,
0.184922338494012,
0.188163832418183,
0.19139485299962947,
0.19461546769967167,
0.19782574332991987,
0.20102574606059073,
0.2042155414286909,
0.2073951943460706,
0.21056476910734964,
0.21372432939771813,
0.21687393830061436,
0.2200136583052821,
0.22314355131420976,
0.22626367865045338,
0.22937410106484582,
0.23247487874309405,
0.2355660713127669,
0.238647737850175,
0.24171993688714516,
0.24478272641769092,
0.24783616390458124,
0.25088030628580943,
0.25391520998096345,
0.2569409308975004,
0.25995752443692605,
0.26296504550088134,
0.26596354849713794,
0.26895308734550394,
0.27193371548364176,
0.2749054858727992,
0.2778684510034563,
0.28082266290088775,
0.2837681731306446,
0.2867050328039543,
0.28963329258304266,
0.29255300268637746,
0.2954642128938359,
0.2983669725517973,
0.3012613305781618,
0.3041473354672967,
0.3070250352949119,
0.3098944777228647,
0.3127557100038969,
0.31560877898630335,
0.3184537311185346,
0.3212906124537343,
0.324119468654212,
0.32694034499585334,
0.329753286372468,
0.3325583373000766,
0.3353555419211378,
0.3381449440087164,
0.3409265869705932,
0.34370051385331846,
0.34646676734620857,
0.3492253897852883,
0.3519764231571782,
0.35471990910292905,
0.3574558889218038,
0.3601844035750078,
0.3629054936893685,
0.3656191995609647,
0.3683255611587076,
0.3710246181278727,
0.37371640979358406,
0.3764009751642531,
0.37907835293496944,
0.38174858149084834,
0.38441169891033206,
0.38706774296844826,
0.38971675114002524,
0.3923587606028639,
0.394993808240869,
0.39762193064713847,
0.4002431641270127,
0.40285754470108354,
0.4054651081081644,
0.4080658898082217,
0.4106599249852684,
0.4132472485502193,
0.415827895143711,
0.4184018991388838,
0.42096929464412963,
0.4235301155058033,
0.42608439531090003,
0.4286321673896988,
0.4311734648183713,
0.4337083204215594,
0.43623676677491807,
0.43875883620762796,
0.44127456080487526,
0.443783972410301,
0.44628710262841953,
0.4487839828270067,
0.4512746441394586,
0.4537591174671205,
0.45623743348158763,
0.4587096226269767,
0.46117571512217015,
0.4636357409630325,
0.46608972992459924,
0.46853771156323926,
0.470979715218791,
0.4734157700166721,
0.4758459048699639,
0.4782701484814703,
0.4806885293457519,
0.4831010757511358,
0.48550781578170077,
0.487908777319239,
0.4903039880451938,
0.49269347544257525,
0.4950772667978515,
0.49745538920281895,
0.4998278695564493,
0.5021947345667155,
0.5045560107523953,
0.5069117244448543,
0.5092619017898079,
0.5116065687490621,
0.5139457511022343,
0.5162794744484545,
0.5186077642080457,
0.5209306456241853,
0.5232481437645479,
0.5255602835229274,
0.5278670896208424,
0.5301685866091216,
0.5324647988694718,
0.5347557506160276,
0.5370414658968836,
0.5393219685956089,
0.5415972824327444,
0.5438674309672835,
0.5461324375981357,
0.5483923255655732,
0.5506471179526623,
0.5528968376866777,
0.5551415075405016,
0.5573811501340064,
0.5596157879354227,
0.5618454432626918,
0.564070138284803,
0.5662898950231159,
0.5685047353526687,
0.5707146810034716,
0.5729197535617855,
0.575119974471388,
0.5773153650348236,
0.5795059464146423,
0.5816917396346225,
0.5838727655809827,
0.5860490450035782,
0.5882205985170861,
0.5903874466021763,
0.5925496096066716,
0.5947071077466928,
0.5968599611077938,
0.5990081896460834,
0.6011518131893349,
0.6032908514380843,
0.6054253239667169,
0.6075552502245418,
0.6096806495368553,
0.6118015411059929,
0.6139179440123705,
0.616029877215514,
0.6181373595550788,
0.6202404097518576,
0.6223390464087788,
0.6244332880118935,
0.6265231529313527,
0.6286086594223741,
0.6306898256261987,
0.6327666695710379,
0.6348392091730102,
0.6369074622370692,
0.6389714464579207,
0.6410311794209312,
0.6430866786030274,
0.6451379613735847,
0.6471850449953096,
0.6492279466251099,
0.6512666833149581,
0.6533012720127457,
0.6553317295631276,
0.65735807270836,
0.6593803180891278,
0.661398482245365,
0.6634125816170663,
0.6654226325450905,
0.6674286512719562,
0.6694306539426292,
0.6714286566053024,
0.6734226752121667,
0.6754127256201767,
0.6773988235918061,
0.6793809847957973,
0.6813592248079031,
0.6833335591116206,
0.6853040030989194,
0.6872705720709603,
0.689233281238809,
0.691192145724142,
0.6931471805599453
];

impl Compressor { pub fn diagnostic_reduction(&self)->f64 { self.state.reduction_db } }
