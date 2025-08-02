package protobuf

import std.convert.*
import stdx.encoding.json.stream.*

extend<K, V> MapField<K, V> <: JsonSerializable & JsonDeserializable<MapField<K, V>> where K <: Hashable & Equatable<K> & Parsable<K> & ToString,
    V <: JsonSerializable & JsonDeserializable<V> {
    public static func fromJson(r: JsonReader): MapField<K, V> {
        var res = MapField<K, V>()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        let k = K.parse(n)
                        let v = r.readValue<V>()
                        res.add(k, v)
                    }
                    r.endObject()
                    break
                case _ => throw Exception()
            }
        }
        return res
    }
    public func toJson(w: JsonWriter): Unit {
        w.startObject()
        for ((k, v) in this.getRawData()) {
            w.writeName(k.toString()).writeValue(v)
        }
        w.endObject()
    }
}
