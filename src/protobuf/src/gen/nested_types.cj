package protobuf.gen

func nestedTypes(
    desc: Desc, /* DescFile | DescMessage */
    res: ArrayList<Desc> /* DescMessage | DescEnum | DescExtension | DescService */
): Unit {
    match (desc) {
        case desc: DescFile =>
            for (message in desc.messages) {
                res.add(message)
                nestedTypes(message, res)
            }
            res.appendAll(desc.enums)
            res.appendAll(desc.services)
            res.appendAll(desc.extensions)
        case desc: DescMessage =>
            for (message in desc.nestedMessages) {
                res.add(message)
                nestedTypes(message, res)
            }
            res.appendAll(desc.nestedEnums)
            res.appendAll(desc.nestedExtensions)
        case _ => ()
    }
}

func nestedTypes(desc: Desc): ArrayList<Desc> {
    let res = ArrayList<Desc>()
    nestedTypes(desc, res)
    res
}
