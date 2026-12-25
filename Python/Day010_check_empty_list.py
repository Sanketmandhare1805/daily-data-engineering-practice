# 246. Write a Python program to check if a given function returns True for at least one element in the list.
# Sample Output:
# True
# False

a = [1, 2, 3, 4, 5]

def is_even(x):
    return x % 2 == 0

print(any(is_even(x) for x in a))  # True
print(all(is_even(x) for x in a))  # False