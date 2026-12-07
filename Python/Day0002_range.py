# Q6. Write a Python function to check whether a number falls within a given range.

def in_range(num, start, end):
    if start <= num <= end:
        return True
    else:
        return False


b = in_range(5, 1, 10)
print(b)

# another way to do it is using the built-in range function
def in_range(num, start, end):
    return num in range(start, end+1)

b = in_range(5, 1, 4)
print(b)

# another way to do it is using the built-in range function with a list
def in_range(num, start, end):
    return num in list(range(start, end+1))

b = in_range(5, 3, 7)
print(b)