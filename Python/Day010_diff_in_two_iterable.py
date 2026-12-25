# 247. Write a Python program to calculate the difference between two iterables, without filtering duplicate values.
# Sample Output:
# [3]

list1 = [1, 2, 3, 4]
list2 = [1, 2, 4]

result = []

for i in list1:
    if i not in list2:
        result.append(i)

print(result)