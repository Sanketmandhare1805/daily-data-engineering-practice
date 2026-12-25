# 248. Write a Python program to get the maximum value of a list, after mapping each element to a value using a given function.
# Sample Output:
# 8
def add_one(x):
    return x + 1

def max_list(numbers):
    result = []
    for i in numbers:
        result.append(add_one(i))
    return max(result)

numbers = [1, 3, 5, 7]
print(max_list(numbers))