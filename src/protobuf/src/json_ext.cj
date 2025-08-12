package protobuf

import std.convert.*
import std.io.*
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

public func Bytes2Message2Json<T>(bytes: Array<Byte>): String where T <: TypedMessage<T> & JsonSerializable {
    let obj = T.fromBytes(SimpleReader(bytes))
    let buf = ByteBuffer()
    let writer = JsonWriter(buf)
    obj.toJson(writer)
    writer.flush()
    let json = readString(buf)
    return json
}

public func Json2Message2Bytes<T>(json: String): Array<Byte> where T <: MessageLite & JsonDeserializable<T> {
    let reader = JsonReader(ByteBuffer(unsafe { json.rawData() }))
    let obj = T.fromJson(reader)
    let w = ArrayListWriter()
    obj.pack(w)
    let bytes = w.data
    return bytes
}

extend<T> RoArray<T> <: JsonSerializable & JsonDeserializable<RoArray<T>> where T <: JsonSerializable & JsonDeserializable<T> {
    public static func fromJson(r: JsonReader): RoArray<T> {
        let arr = r.readValue<Array<T>>()
        return RoArray<T>(arr)
    }
    public func toJson(w: JsonWriter): Unit {
        w.writeValue(data)
    }
}

extend<K, V> MapMessage<K, V> <: JsonSerializable & JsonDeserializable<MapMessage<K, V>> where K <: Hashable & Equatable<K> & Parsable<K> & ToString,
    V <: JsonSerializable & JsonDeserializable<V> {
    public static func fromJson(r: JsonReader): MapMessage<K, V> {
        var res = MapMessage<K, V>()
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

extend<T> PbMessage<T> <: JsonSerializable & JsonDeserializable<PbMessage<T>> where T <: JsonSerializable & JsonDeserializable<T> {
    public static func fromJson(r: JsonReader): PbMessage<T> {
        let t = r.readValue<T>()
        return PbMessage<T>(t)
    }
    public func toJson(w: JsonWriter): Unit {
        if (let Some(v) <- data) {
            w.writeValue(v)
        } else {
            w.startObject()
            w.endObject()
        }
    }
}

extend<T> RepeatedField<T> <: JsonSerializable & JsonDeserializable<RepeatedField<T>> where T <: JsonSerializable & JsonDeserializable<T> {
    public static func fromJson(r: JsonReader): RepeatedField<T> {
        let t = r.readValue<T>()
        return RepeatedField<T>(t)
    }
    public func toJson(w: JsonWriter): Unit {
        w.writeValue(getRawData())
    }
}

extend<T> RepeatedMessage<T> <: JsonSerializable & JsonDeserializable<RepeatedMessage<T>> where T <: JsonSerializable & JsonDeserializable<T> {
    public static func fromJson(r: JsonReader): RepeatedMessage<T> {
        let t = r.readValue<T>()
        return RepeatedMessage<T>(t)
    }
    public func toJson(w: JsonWriter): Unit {
        w.writeValue(getRawData())
    }
}
