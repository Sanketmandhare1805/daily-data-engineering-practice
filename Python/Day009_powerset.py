# 256. Write a Python program to get the powerset of a given iterable.
# Sample Output:
# Original list elements:
# [1, 2]
# Powerset of the said list:
# [(), (1,), (2,), (1, 2)]
# Original list elements:
# [1, 2, 3, 4]
# Powerset of the said list:
# [(), (1,), (2,), (3,), (4,), (1, 2), (1, 3), (1, 4), (2, 3), (2, 4), (3, 4), (1, 2, 3), (1, 2, 4), (1, 3, 4), (2, 3, 4), (1, 2, 3, 4)]

a = [1, 2]
powerset = [[]]
for elem in a:
    for subset in powerset:
        powerset = powerset + [subset + [elem]]
print(powerset)