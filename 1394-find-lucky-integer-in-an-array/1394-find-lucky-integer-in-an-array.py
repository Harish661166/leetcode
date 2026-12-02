class Solution:
    def findLucky(self, arr):
        count = {}

        for x in arr:
            count[x] = count.get(x, 0) + 1

        ans = -1

        for x in count:
            if x == count[x]:
                ans = max(ans, x)

        return ans        