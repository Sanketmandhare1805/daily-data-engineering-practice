#275. Write a Python program to add all elements of a list of integers except the number at index. Return the updated string.
#Sample Data:
#([0, 9, 2, 4, 5, 6] -> [26, 17, 24, 22, 21, 20]
#([-4, 0, 6, 1, 0, 2]) -> [9, 5, -1, 4, 5, 3]
#([1, 2, 3]) -> [5, 4, 3]
#([-4, 0, 5, 1, 0, 1]) -> [7, 3, -2, 2, 3, 2]

l1 = [0, 9, 2, 4, 5, 6]

total = sum(l1)

result = []

for i in range(len(l1)):
    result.append(total - l1[i])

print(result)