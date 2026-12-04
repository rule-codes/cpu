// swift-linter:disable:next unchecked sendable without reason
// REASON: a padded value is noncopyable and the only owner of its allocation, which holds one `T` and nothing else;
// the pointer is let and nothing outside the value points into the allocation, so whoever holds it has the `T` alone.
extension CPU.Cache.Padded: @unchecked Swift.Sendable where T: ~Copyable & Swift.Sendable {}
