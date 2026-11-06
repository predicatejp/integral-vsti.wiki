// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
use std::{collections::VecDeque, mem::size_of};

#[derive(Default, Debug)]
pub struct Counts {
    pub comparisons: usize,
    pub pops: usize,
    pub front_pops: usize,
    pub back_pops: usize,
    pub pushes: usize,
    pub node_updates: usize,
}
pub trait Maximum: Clone {
    fn new(length: usize) -> Self;
    fn reset(&mut self);
    fn process_sample(&mut self, value: f64) -> f64;
    fn counted_sample(&mut self, value: f64, counts: &mut Counts) -> f64;
    fn heap_bytes(&self) -> usize;
    fn valid(&self) -> bool;
}

#[derive(Clone, Debug, PartialEq)]
pub struct DequeState { queue: VecDeque<(usize, f64)>, position: usize }
#[derive(Clone, Debug, PartialEq)]
pub struct Deque { state: DequeState, length: usize }
impl Deque {
    #[inline]
    fn update_sample<const COUNT: bool>(&mut self, value: f64, counts: &mut Counts) -> f64 {
        let n = self.state.position;
        self.state.position += 1;
        while self.state.queue.front().is_some_and(|&(at, _)| {
            if COUNT { counts.comparisons += 1; }
            at + self.length <= n
        }) {
            self.state.queue.pop_front();
            if COUNT { counts.pops += 1; counts.front_pops += 1; }
        }
        while self.state.queue.back().is_some_and(|&(_, old)| {
            if COUNT { counts.comparisons += 1; }
            old <= value
        }) {
            self.state.queue.pop_back();
            if COUNT { counts.pops += 1; counts.back_pops += 1; }
        }
        self.state.queue.push_back((n, value));
        if COUNT { counts.pushes += 1; }
        self.state.queue.front().unwrap().1
    }
}
impl Maximum for Deque {
    fn new(length: usize) -> Self {
        assert!(length > 0);
        Self { state: DequeState { queue: VecDeque::with_capacity(length), position: 0 }, length }
    }
    fn reset(&mut self) { self.state.queue.clear(); self.state.position = 0; }
    #[inline]
    fn process_sample(&mut self, value: f64) -> f64 {
        self.update_sample::<false>(value, &mut Counts::default())
    }
    fn counted_sample(&mut self, value: f64, counts: &mut Counts) -> f64 {
        self.update_sample::<true>(value, counts)
    }
    fn heap_bytes(&self) -> usize { self.state.queue.capacity() * size_of::<(usize, f64)>() }
    fn valid(&self) -> bool {
        let values: Vec<_> = self.state.queue.iter().copied().collect();
        values.len() <= self.length && values.iter().all(|&(i, v)| v.is_finite() && v >= 0.0 && i < self.state.position && i + self.length >= self.state.position)
            && values.windows(2).all(|w| w[0].0 < w[1].0 && w[0].1 > w[1].1)
    }
}

#[derive(Clone, Debug, PartialEq)]
pub struct TreeState { nodes: Vec<f64>, position: usize }
#[derive(Clone, Debug, PartialEq)]
pub struct Tree { state: TreeState, length: usize, leaves: usize }
impl Tree {
    #[inline]
    fn update_sample<const COUNT: bool>(&mut self, value: f64, counts: &mut Counts) -> f64 {
        let mut node = self.leaves + self.state.position;
        self.state.nodes[node] = value;
        self.state.position += 1;
        if self.state.position == self.length { self.state.position = 0; }
        while node > 1 {
            node /= 2;
            self.state.nodes[node] = self.state.nodes[2 * node].max(self.state.nodes[2 * node + 1]);
            if COUNT { counts.comparisons += 1; counts.node_updates += 1; }
        }
        self.state.nodes[1]
    }
}
impl Maximum for Tree {
    fn new(length: usize) -> Self {
        assert!(length > 0);
        let leaves = length.next_power_of_two();
        Self { state: TreeState { nodes: vec![0.0; 2 * leaves], position: 0 }, length, leaves }
    }
    fn reset(&mut self) { self.state.nodes.fill(0.0); self.state.position = 0; }
    #[inline]
    fn process_sample(&mut self, value: f64) -> f64 {
        self.update_sample::<false>(value, &mut Counts::default())
    }
    fn counted_sample(&mut self, value: f64, counts: &mut Counts) -> f64 {
        self.update_sample::<true>(value, counts)
    }
    fn heap_bytes(&self) -> usize { self.state.nodes.capacity() * size_of::<f64>() }
    fn valid(&self) -> bool {
        self.state.position < self.length && self.state.nodes.iter().all(|v| v.is_finite() && *v >= 0.0)
            && (1..self.leaves).all(|i| self.state.nodes[i] == self.state.nodes[2*i].max(self.state.nodes[2*i+1]))
            && self.state.nodes[self.leaves+self.length..].iter().all(|v| *v == 0.0)
    }
}
