package protobuf

public class RepeatedWrapper<T> {
    public RepeatedWrapper(public let data: ArrayList<T>) {}
    public init() {
        this(ArrayList<T>())
    }
}

public class MapWrapper<K, V> where K <: Hashable & Equatable<K> {
    public MapWrapper(public let data: HashMap<K, V>) {}
    public init() {
        this(HashMap<K, V>())
    }
}
