#Q270. Write a Python program to check if the elements of the first list are contained in the second one regardless of order.
# Sample Output:
# True
# True
# False
# True

a = [1, 2, 3, 4, 5, 6, 7]
b = [3, 4, 6]

count = 0

for i in b:
    if i in a:
        count += 1

if count == len(b):
    print(True)
else:
    print(False)