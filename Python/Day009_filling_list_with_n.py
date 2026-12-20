# 251. Write a Python program that fills a list with the specified value.
# Sample Output:
# [0, 0, 0, 0, 0, 0, 0]
# [3, 3, 3, 3, 3, 3, 3, 3]
# [-2, -2, -2, -2, -2]
# [3.2, 3.2, 3.2, 3.2, 3.2]

a = []
n = 7
value = 0
for i in range(n):
    a.append(value)
print(a)