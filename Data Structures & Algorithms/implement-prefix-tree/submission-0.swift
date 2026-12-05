class PrefixNode {
    var isWord: Bool = false
    var children: [PrefixNode?] = Array(repeating: nil, count: 26)
}

class PrefixTree {
    private let node = PrefixNode()

    func insert(_ word: String) {
        var cur = node;

        for c in word {
            let index = Int(c.asciiValue! - Character("a").asciiValue!)
            if cur.children[index] == nil {
                cur.children[index] = PrefixNode()
            }

            cur = cur.children[index]!
        }

        cur.isWord = true
    }

    func search(_ word: String) -> Bool {
        var cur = node;

        for c in word {
            let index = Int(c.asciiValue! - Character("a").asciiValue!)
            if cur.children[index] == nil {
                return false
            }

            cur = cur.children[index]!
        }

        return cur != nil && cur.isWord
    }

    func startsWith(_ prefix: String) -> Bool {
        var cur = node;

        for c in prefix {
            let index = Int(c.asciiValue! - Character("a").asciiValue!)
            if cur.children[index] == nil {
                return false
            }

            cur = cur.children[index]!
        }

        return cur != nil
    }
}
