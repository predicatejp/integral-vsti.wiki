"""Count source-level scalar arithmetic, without compiling or evaluating DSP samples.

Only expressions with two constant operands are folded. The count is not an
assembly instruction count: identity operations, CSE, register allocation,
integer addressing, memory traffic and compiler instruction selection differ.
"""
import ast
from collections import Counter
import json
from pathlib import Path


class Model:
    def __init__(self):
        self.constants = {"T2", "T4", "T6", "scale", "n", "sign"}
        self.operations = Counter()
        self.cells = 0

    def expression(self, expression):
        def walk(node):
            if isinstance(node, ast.Constant):
                return True
            if isinstance(node, ast.Name):
                return node.id in self.constants
            if isinstance(node, ast.Subscript):
                return False
            if isinstance(node, ast.UnaryOp):
                constant = walk(node.operand)
                if not constant:
                    self.operations["sign_change"] += 1
                return constant
            if isinstance(node, ast.BinOp):
                a, b = walk(node.left), walk(node.right)
                if not (a and b):
                    key = {ast.Add: "add_sub", ast.Sub: "add_sub", ast.Mult: "multiply", ast.Div: "divide_constant" if b else "divide_variable"}[type(node.op)]
                    self.operations[key] += 1
                return a and b
            if isinstance(node, ast.Call):
                for arg in node.args:
                    walk(arg)
                self.operations[node.func.id] += 1
                return False
            raise AssertionError(ast.dump(node))
        return walk(ast.parse(expression, mode="eval").body)

    def assign(self, name, expression):
        constant = self.expression(expression)
        if constant:
            self.constants.add(name)
        else:
            self.constants.discard(name)

    def locator(self, q):
        self.assign("phase", f"{q} - floor({q} + 0.0)")
        self.assign("position", "phase * n")
        self.assign("index", "to_int(position)")
        self.assign("t", "position - to_float(index)")

    def result(self):
        return {**dict(self.operations), "coefficient_cell_reads": self.cells}


moment = Model()
for name, expression in [
    ("d", "b-a"), ("e", "c-a"), ("center", "(d+e)*(1.0/3.0)"),
    ("x", "-center"), ("y", "d-center"), ("z", "e-center"),
    ("h2", "-(x*y+x*z+y*z)"), ("h3", "x*y*z"),
    ("even", "1.0+h2*(-T2/12.0+h2*(T4/360.0-h2*T6/20160.0))-h3*h3*T6/20160.0"),
    ("odd", "h3*(-T2/60.0+h2*(T4/1260.0-h2*T6/60480.0))"),
    ("q", "a+center"),
]:
    moment.assign(name, expression)
moment.locator("q")
moment.cells = 1
for name, expression in [
    ("p3", "3.0*p[3]"), ("p4", "6.0*p[4]"), ("p5", "10.0*p[5]"),
    ("value", "sign*scale*(p[2]+t*(p3+t*(p4+t*p5)))"),
    ("slope", "scale*n*(p3+t*(2.0*p4+t*3.0*p5))"),
    ("output", "value*even+slope*odd"),
]:
    moment.assign(name, expression)

direct = Model()
direct.assign("span", "c-a")
direct.expression("span*n")
for q in ["a", "b", "c"]:
    direct.locator(q)
    direct.cells += 1
    direct.expression("p[0]+t*(p[1]+t*(p[2]+t*(p[3]+t*(p[4]+t*p[5]))))")
for _ in range(2):
    direct.assign("distance", "b-a")
    direct.expression("distance*n")
    direct.expression("(gb-ga)/distance")
direct.expression("2.0*(upper-lower)/span")

same_cell = Model()
same_cell.assign("span", "c-a")
same_cell.expression("span*n")
same_cell.locator("a")
same_cell.assign("x", "t")
same_cell.assign("y", "x+(b-a)*n*sign")
same_cell.assign("z", "x+span*n*sign")
same_cell.cells = 1
for name, expression in [
    ("e1", "x+y+z"), ("e2", "x*y+x*z+y*z"),
    ("h2", "e1*e1-e2"), ("h3", "e1*h2-e2*e1+x*y*z"),
    ("output", "sign*scale*(p[2]+p[3]*e1+p[4]*h2+p[5]*h3)"),
]:
    same_cell.assign(name, expression)

result = {
    "scope": "Sine Table::second and sine_average_sample arithmetic; excludes sort, selection guards, Bank mix/gain, integer address math, history updates and output mixing",
    "constant_operands": sorted(Model().constants),
    "folding": "Only wholly constant expression trees; does not remove multiply-by-one/add-zero or perform CSE/FMA.",
    "baseline_distinct_points": direct.result(),
    "baseline_three_points_in_same_cell": same_cell.result(),
    "carrier_sine_moment": moment.result(),
    "baseline_cell_crossing": {"floor": 8, "coefficient_cell_reads": 7, "explanation": "One trial locator, then seven raw-waveform quadrature locations."},
    "moment_guards": {"add_sub": 1, "compare": 2, "abs": 1},
    "instructions_measured": False,
}
path = Path(__file__).with_name("sine-carrier-operations.json")
path.write_text(json.dumps(result, indent=2)+"\n")
print(json.dumps(result, indent=2))
