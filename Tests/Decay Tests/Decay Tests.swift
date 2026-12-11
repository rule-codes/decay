import Decay
import Quantity_Test_Support
import Testing

enum `Decay Tests` {}

extension `Decay Tests` {
    @Suite struct `Decay is a kind of quantity in nepers per second` {
        @Test func `Its dimension is time: -1`() {
            #expect(Decay.dimension == Quantity.Dimension(time: -1))
        }

        @Test func `An amount given in nepers per second keeps its scalar`() {
            #expect(Decay.amount(2.5).underlying == 2.5)
        }

        @Test func `An amount is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Decay.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Decay.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Decay.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }

        @Test(arguments: [(1.5, 2.0), (-3.0, 0.5), (0.0, 4.0)])
        func `Amounts add, scale and compare as quantity gives every kind`(lhs: Double, rhs: Double) {
            #expect(Quantity.Laws.dimension(Decay.self))
            #expect(Quantity.Laws.addition(Decay.self, lhs, rhs))
            #expect(Quantity.Laws.scaling(Decay.self, lhs, by: rhs))
            #expect(Quantity.Laws.division(Decay.self, lhs, by: rhs))
            #expect(Quantity.Laws.comparison(Decay.self, lhs, rhs))
        }
    }
}
