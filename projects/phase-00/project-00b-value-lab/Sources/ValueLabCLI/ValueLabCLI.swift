import ValueLabCore

@main
struct ValueLabCLI {
    static func main() {
        let s = ValueDemos.structCopyDemo()
        print("struct copy demo — original: \(s.original), copy: \(s.copy)")
        let c = ValueDemos.classShareDemo()
        print("class share demo — first: \(c.first), second: \(c.second)")
        print("TODO: add mutating / inout / weak demos")
    }
}
