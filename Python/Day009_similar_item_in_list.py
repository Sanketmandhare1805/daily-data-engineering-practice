#257. Write a Python program to check if two given lists contain the same elements regardless of order.
# Sample Output:
# Original list elements:
# [1, 2, 4]
# [2, 4, 1]
# Check two said lists contain the same elements regardless of order!
# True
# Original list elements:
# [1, 2, 3]
# [1, 2, 3]
# Check two said lists contain the same elements regardless of order!
# True
# Original list elements:
# [1, 2, 3]
# [1, 2, 4]
# Check two said lists contain the same elements regardless of order!
# False

a = [1, 2, 4]
b = [2, 4, 1]
result = sorted(a) == sorted(b)
print(result)

#or another method
for elem in a:
    if elem not in b:
        print(False)
        break
else:
    print(True)