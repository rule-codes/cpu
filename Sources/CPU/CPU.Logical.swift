public import Cardinal
public import Ordinal
public import Tagged

extension CPU {

    public enum Logical {}
}

extension CPU.Logical {

    public typealias Count = Tagged<CPU.Logical, Cardinal>

    public typealias ID = Tagged<CPU.Logical, Ordinal>
}
