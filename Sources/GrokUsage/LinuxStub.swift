#if !os(macOS)
import Foundation

@main
enum GrokUsageLinux {
    static func main() {
        FileHandle.standardError.write(Data("Grok Usage is a Mac menu bar app. Build it on a Mac with ./scripts/build.sh\n".utf8))
        exit(1)
    }
}
#endif
