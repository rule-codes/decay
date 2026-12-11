@frozen public enum Decay {}

extension Decay: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(time: -1) }
}

extension Decay {
    public typealias Value<Scalar> = Tagged<Decay, Scalar>
}
