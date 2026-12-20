#Q260. Write a Python program to check if all the elements of a list are included in another given list.
# Sample Output:
# True
# False

a = [1, 2, 3, 4]
b = [2, 3]
result = all(elem in a for elem in b)
print(result)

#or another method
for elem in b:
    if elem not in a:
        print(False)
        break
else:
    print(True)