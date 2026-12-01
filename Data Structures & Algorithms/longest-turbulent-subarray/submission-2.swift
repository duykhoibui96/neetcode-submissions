class Solution {
    func maxTurbulenceSize(_ arr: [Int]) -> Int {
        var left = 0
        var sign = 0
        var maxLength = 1

        for right in 1..<arr.count {
            let previous = arr[right - 1]
            let current = arr[right]

            if previous == current {
                left = right
                sign = 0
                continue
            }

            if sign == 0 {
                sign = if previous < current { 1 } else { -1 }
                maxLength = max(maxLength, right - left + 1)
                continue
            }

            if sign == 1 {
                if previous > current {
                    maxLength = max(maxLength, right - left + 1)
                    sign = -1
                }
                else {
                    left = right - 1
                    sign = 1
                }

                continue
            }

            if sign == -1 {
                if previous < current {
                    maxLength = max(maxLength, right - left + 1)
                    sign = 1
                }
                else {
                    left = right - 1
                    sign = -1
                }

                continue
            }
        }

        return maxLength
    }
}
