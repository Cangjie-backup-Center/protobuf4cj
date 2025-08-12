package p0

import std.collection.*
import std.convert.*
import stdx.encoding.json.stream.*
//import ohos.ark_interop_macro.*
//import ohos.ark_interop.*
import protobuf.*

//@InteropV2[ArkTS]
public class Example3_e31 <: MessageLite & TypedMessage<Example3_e31> & JsonSerializable & JsonDeserializable<Example3_e31> {
    var url: String

    public init(
        url!: String = ""
    ) {
        this.url = url
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!url.isEmpty()) { _x += 1 + binSize(url) }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => url = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!url.isEmpty()) { outappend(10); out.packBin(url) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example3_e31 { let _x = Example3_e31(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Example3_e31 {
        var res = Example3_e31()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'url'=>res.url = r.readValue<String>()
                            case _ => ()
                        }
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
        if (!url.isEmpty()) { w.writeName('url').writeValue(url) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample3_e31(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example3_e31>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample3_e31(json: String): Array<Byte> {
    return Json2Message2Bytes<Example3_e31>(json)
}

//@InteropV2[ArkTS]
public class Example3 <: MessageLite & TypedMessage<Example3> & JsonSerializable & JsonDeserializable<Example3> {
    var field1: BytesSlice
    var field4: MapMessage<UInt64, Example3_e31>
    var field5: MapMessage<String, Example3_e31>
    var field6: Int64
    var field7: UInt64
    var field8: RepeatedField<Int64>

    public init(
        field1!: BytesSlice = BytesSlice(),
        field4!: MapField<UInt64, Example3_e31> = MapField(),
        field5!: MapField<String, Example3_e31> = MapField(),
        field6!: Int64 = 0,
        field7!: UInt64 = UInt64(0),
        field8!: Array<Int64> = []
    ) {
        this.field1 = field1
        this.field4 = MapMessage<UInt64, Example3_e31>(field4)
        this.field5 = MapMessage<String, Example3_e31>(field5)
        this.field6 = field6
        this.field7 = field7
        this.field8 = RepeatedField<Int64>(field8)
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!field1.isEmpty()) { _x += 1 + binSize(field1) }
        if (!field4.isEmpty()) { for ((_k, _v) in field4) { var _s = 0; if (_k != 0) { _s += 1 + varintSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; _x += 1 + varintSize(_s) + _s } }
        if (!field5.isEmpty()) { for ((_k, _v) in field5) { var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; _x += 1 + varintSize(_s) + _s } }
        if (field6 != 0) { _x += 1 + varintSize(field6) }
        if (field7 != 0) { _x += 1 + varintSize(field7) }
        if (!field8.isEmpty()) { var _s = 0; for (_i in field8) { _s += varintSize(_i) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => field1 = src.parseBytesSlice()
                case 3 => let _s = subReader(src); var _k = UInt64(0); var _v = Example3_e31(); while (!_s.isEmpty()) { match (_s.parseTag()[0]) { case 1 => _k = _s.parseUInt64() case 2 => _v.unpack(subReader(_s)) case _ => throw ParseValueExecption("map") } }; s_add(field4, _k, _v)
                case 4 => let _s = subReader(src); var _k = ""; var _v = Example3_e31(); while (!_s.isEmpty()) { match (_s.parseTag()[0]) { case 1 => _k = _s.parseString() case 2 => _v.unpack(subReader(_s)) case _ => throw ParseValueExecption("map") } }; s_add(field5, _k, _v)
                case 6 => field6 = src.parseInt64()
                case 7 => field7 = src.parseUInt64()
                case 8 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(field8, _s.parseInt64()) } } else { s_add(field8, src.parseInt64()) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!field1.isEmpty()) { outappend(10); out.packBin(field1) }
        if (!field4.isEmpty()) { for ((_k, _v) in field4) { outappend(26); var _s = 0; if (_k != 0) { _s += 1 + varintSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; out.packVarint(_s); if (_k != 0) { outappend(8); out.packVarint(_k) }; if (!_v.isEmpty()) { outappend(18); out.packVarint(_v.size); _v.pack(out) } } }
        if (!field5.isEmpty()) { for ((_k, _v) in field5) { outappend(34); var _s = 0; if (!_k.isEmpty()) { _s += 1 + binSize(_k) }; if (!_v.isEmpty()) { _s += 1 + binSize(_v) }; out.packVarint(_s); if (!_k.isEmpty()) { outappend(10); out.packBin(_k) }; if (!_v.isEmpty()) { outappend(18); out.packVarint(_v.size); _v.pack(out) } } }
        if (field6 != 0) { outappend(48); out.packVarint(field6) }
        if (field7 != 0) { outappend(56); out.packVarint(field7) }
        if (!field8.isEmpty()) { outappend(66); var _s = 0; for (_i in field8) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in field8) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):Example3 { let _x = Example3(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): Example3 {
        var res = Example3()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'field1'=>res.field1=RoArray(r.readValue<Array<UInt8>>())
                            case 'field4'=>res.field4.putAll(r.readValue<MapMessage<UInt64, Example3_e31>>())
                            case 'field5'=>res.field5.putAll(r.readValue<HashMap<String, Example3_e31>>())
                            case 'field6'=>res.field6=Int64.parse(r.readValue<String>())
                            case 'field7'=>res.field7=UInt64.parse(r.readValue<String>())
                            case 'field8'=>res.field8.appendAll(r.readValue<Array<Int64>>())
                            case _ => ()
                        }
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
        if (!field1.isEmpty()) { w.writeName('field1').writeValue(field1) }
        if (!field4.isEmpty()) { w.writeName('field4').writeValue(field4) }
        if (!field5.isEmpty()) { w.writeName('field5').writeValue(field5.getRawData()) }
        if (field6 != 0) { w.writeName('field6').writeValue(field6.toString()) }
        if (field7 != 0) { w.writeName('field7').writeValue(field7.toString()) }
        if (!field8.isEmpty()) { w.writeName('field8').writeValue(field8.getRawData()) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackExample3(bytes: Array<Byte>): String {
    return Bytes2Message2Json<Example3>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packExample3(json: String): Array<Byte> {
    return Json2Message2Bytes<Example3>(json)
}

//@InteropV2[ArkTS]
public class t1 <: MessageLite & TypedMessage<t1> & JsonSerializable & JsonDeserializable<t1> {
    var type_: Int64

    public init(
        type_!: Int64 = 0
    ) {
        this.type_ = type_
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (type_ != 0) { _x += 1 + varintSize(type_) }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => type_ = src.parseInt64()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (type_ != 0) { outappend(8); out.packVarint(type_) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):t1 { let _x = t1(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): t1 {
        var res = t1()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'type_'=>res.type_=Int64.parse(r.readValue<String>())
                            case _ => ()
                        }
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
        if (type_ != 0) { w.writeName('type_').writeValue(type_.toString()) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackt1(bytes: Array<Byte>): String {
    return Bytes2Message2Json<t1>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packt1(json: String): Array<Byte> {
    return Json2Message2Bytes<t1>(json)
}

//@InteropV2[ArkTS]
public class t2 <: MessageLite & TypedMessage<t2> & JsonSerializable & JsonDeserializable<t2> {
    var type_: RepeatedField<Int64>

    public init(
        type_!: Array<Int64> = []
    ) {
        this.type_ = RepeatedField<Int64>(type_)
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!type_.isEmpty()) { var _s = 0; for (_i in type_) { _s += varintSize(_i) }; _x += 1 + varintSize(_s) + _s }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => if (_x[1] == PREFIXED) { let _s = subReader(src); while (!_s.isEmpty()) { s_add(type_, _s.parseInt64()) } } else { s_add(type_, src.parseInt64()) }
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!type_.isEmpty()) { outappend(10); var _s = 0; for (_i in type_) { _s += varintSize(_i) }; out.packVarint(_s); for (_i in type_) { out.packVarint(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):t2 { let _x = t2(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): t2 {
        var res = t2()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'type_'=>res.type_.appendAll(r.readValue<Array<Int64>>())
                            case _ => ()
                        }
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
        if (!type_.isEmpty()) { w.writeName('type_').writeValue(type_.getRawData()) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackt2(bytes: Array<Byte>): String {
    return Bytes2Message2Json<t2>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packt2(json: String): Array<Byte> {
    return Json2Message2Bytes<t2>(json)
}

//@InteropV2[ArkTS]
public class t3 <: MessageLite & TypedMessage<t3> & JsonSerializable & JsonDeserializable<t3> {
    var type_: String

    public init(
        type_!: String = ""
    ) {
        this.type_ = type_
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!type_.isEmpty()) { _x += 1 + binSize(type_) }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => type_ = src.parseString()
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!type_.isEmpty()) { outappend(10); out.packBin(type_) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):t3 { let _x = t3(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): t3 {
        var res = t3()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'type_'=>res.type_ = r.readValue<String>()
                            case _ => ()
                        }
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
        if (!type_.isEmpty()) { w.writeName('type_').writeValue(type_) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackt3(bytes: Array<Byte>): String {
    return Bytes2Message2Json<t3>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packt3(json: String): Array<Byte> {
    return Json2Message2Bytes<t3>(json)
}

//@InteropV2[ArkTS]
public class t4 <: MessageLite & TypedMessage<t4> & JsonSerializable & JsonDeserializable<t4> {
    var type_: RepeatedField<String>
    var extend_: PbMessage<t3>

    public init(
        type_!: Array<String> = [],
        extend_!: Option<t3> = None
    ) {
        this.type_ = RepeatedField<String>(type_)
        this.extend_ = PbMessage<t3>(extend_)
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!type_.isEmpty()) { for (_i in type_) { _x += 1 + binSize(_i) } }
        if (let Some(_v) <- extend_.nonEmptyData()) { _x += 1 + binSize(_v) }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => s_add(type_, src.parseString())
                case 2 => extend_.getOrDefault(this).unpack(subReader(src))
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!type_.isEmpty()) { for (_i in type_) { outappend(10); out.packBin(_i) } }
        if (let Some(_v) <- extend_.nonEmptyData()) { outappend(18); out.packVarint(_v.size); _v.pack(out) }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):t4 { let _x = t4(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): t4 {
        var res = t4()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'type_'=>res.type_.appendAll(r.readValue<Array<String>>())
                            case 'extend_'=>res.extend_ = PbMessage(r.readValue<t3>())
                            case _ => ()
                        }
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
        if (!type_.isEmpty()) { w.writeName('type_').writeValue(type_.getRawData()) }
        if (let Some(_v) <- extend_.nonEmptyData()) { w.writeName('extend_').writeValue(extend_) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackt4(bytes: Array<Byte>): String {
    return Bytes2Message2Json<t4>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packt4(json: String): Array<Byte> {
    return Json2Message2Bytes<t4>(json)
}

//@InteropV2[ArkTS]
public class t5 <: MessageLite & TypedMessage<t5> & JsonSerializable & JsonDeserializable<t5> {
    var field1: RepeatedField<BytesSlice>

    public init(
        field1!: Array<Bytes> = []
    ) {
        this.field1 = RepeatedField<BytesSlice>(field1.size) { _i => BytesSlice(field1[_i]) }
    }

    //@InteropV2[ArkTS,Invisible]
    protected func m_size(): Int64 {
        var _x = 0
        if (!field1.isEmpty()) { for (_i in field1) { _x += 1 + binSize(_i) } }
        return _x
    }

    public func unpack(src: BytesReader): Unit {
        while (!src.isEmpty()) {
            let _x = src.parseTag();log1(_x)
            match (_x[0]) {
                case 1 => s_add(field1, src.parseBytesSlice())
                case _ => m_unknown(src, _x)
            }
        }
        markDirty()
    }

    //@InteropV2[ArkTS,Invisible]
    public func pack(out: BytesWriter): Unit {
        let outappend=out.append
        if (!field1.isEmpty()) { for (_i in field1) { outappend(10); out.packBin(_i) } }
        m_unknown(out)
    }

    //@InteropV2[ArkTS,Invisible]
    public static func fromBytes(src: BytesReader):t5 { let _x = t5(); _x.unpack(src); _x }
    public static func fromJson(r: JsonReader): t5 {
        var res = t5()
        while (let Some(v) <- r.peek()) {
            match (v) {
                case BeginObject =>
                    r.startObject()
                    while (r.peek() != EndObject) {
                        let n = r.readName()
                        match (n) {
                            case 'field1'=>let src:Array<Array<Byte>>=r.readValue();res.field1 = RepeatedField<BytesSlice>(src.size) { _i => BytesSlice(src[_i]) }
                            case _ => ()
                        }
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
        if (!field1.isEmpty()) { w.writeName('field1').writeValue(field1) }
        w.endObject()
    }
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func unpackt5(bytes: Array<Byte>): String {
    return Bytes2Message2Json<t5>(bytes)
}
//@Interop[ArkTS] /*InteropJsonFunc*/
public func packt5(json: String): Array<Byte> {
    return Json2Message2Bytes<t5>(json)
}
