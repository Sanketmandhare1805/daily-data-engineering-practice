#1. Write a Python function to find the maximum of three numbers.

def max3(a, b, c):
    if a >= b and a >= c:
        return a
    elif b >= a and b >= c:
        return b
    else:
        return c

print(max3(45, 76, 23))

# another way to do it is using the built-in max function
def max3(a, b, c):
    return max(a, b, c)

print(max3(45, 76, 23))