extension CPU.Atomic.Update {

    public enum Ordering: Sendable {

        case relaxed

        case acquiring

        case releasing

        case acquiringAndReleasing
    }
}
