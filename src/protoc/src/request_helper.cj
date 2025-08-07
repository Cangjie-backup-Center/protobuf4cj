package protoc

class ReqHelper {
    var tsout: String = '.'
    ReqHelper(let req: CodeGeneratorRequest) {
        if (req.hasParameter) {
            for (pair in req.parameter.split(',')) {
                let kv = pair.split('=')
                match (kv[0]) {
                    case 'tsout' => tsout = kv[1]
                    case _ => ()
                }
            }
        }
    }
}

var reqHelper: ReqHelper = unsafe { zeroValue() }
