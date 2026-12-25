# 249. Write a Python program to get the minimum value of a list, after mapping each element to a value using a given function.
# Sample Output:
# 2

def subtract_one(x):
    return x - 1

def min_list(numbers):
    result = []
    for i in numbers:
        result.append(subtract_one(i))
    return min(result)

numbers = [5, 2, 8, 4]
print(min_list(numbers))