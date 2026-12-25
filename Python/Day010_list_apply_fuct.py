# 250. Write a Python program to calculate the sum of a list, after mapping each element to a value using the provided function.
# Sample Output:
# 20

def add_two(x):
    return x + 2

def sum_list(numbers):
    total = 0
    for i in numbers:
        total += add_two(i)
    return total

numbers = [1, 2, 3, 4]
print(sum_list(numbers))