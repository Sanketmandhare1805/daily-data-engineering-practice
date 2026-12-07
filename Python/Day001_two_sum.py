# Given an array of integers nums and an integer target, return the indices of the two numbers such that their sum is equal to the target.
#You may assume that each input has exactly one solution, and you cannot use the same element twice.
#You can return the answer in any order.

def two_sum(nums, target):
    seen = {}

    for i, num in enumerate(nums):
        diff = target - num

        if diff in seen:
            return [seen[diff], i]

        seen[num] = i

    return []

print(two_sum([2, 7, 11, 15], 9))
