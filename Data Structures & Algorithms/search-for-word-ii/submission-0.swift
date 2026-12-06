class TrieNode {
    var children: [TrieNode?] = Array(repeating: nil, count: 26)
    var isWord = false
}

class Solution {
    var rows = 0, cols = 0
    let dirs = [(1, 0), (-1, 0), (0, 1), (0, -1)]

    func findWords(_ board: [[Character]], _ words: [String]) -> [String] {
        let root = TrieNode()

        for word in words {
            var node = root

            for c in word {
                let i = Int(c.asciiValue! - Character("a").asciiValue!)

                if node.children[i] == nil {
                    node.children[i] = TrieNode()
                }

                node = node.children[i]!
            }

            node.isWord = true
        }

        var result = Set<String>()
        var board = board
        rows = board.count
        cols = board[0].count

        for r in 0..<rows {
            for c in 0..<cols {
                dfs(r, c, root, "", &board, &result)
            }
        }

        return Array(result)
    }

    private func dfs(_ r: Int, _ c: Int, _ node: TrieNode, _ prefix: String, _ board: inout [[Character]], _ result: inout Set<String>) {
        guard r >= 0, c >= 0, r < rows, c < cols else {
            return
        }

        let ch = board[r][c]
        if ch == "#" {
            return
        }

        let i = Int(ch.asciiValue! - Character("a").asciiValue!)
        guard let next = node.children[i] else {
            return
        }

        let word = prefix + String(ch)
        if next.isWord {
            result.insert(word)
        }

        board[r][c] = "#"
        for (dr, dc) in dirs {
            dfs(r + dr, c + dc, next, word, &board, &result)
        }

        board[r][c] = ch
    }
}
