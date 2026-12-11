public import Cardinal
public import Tagged

extension CPU {

    public enum Core {}
}

extension CPU.Core {

    public typealias Count = Tagged<CPU.Core, Cardinal>
}
