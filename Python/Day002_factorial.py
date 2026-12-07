# Q5. Write a Python function to calculate the factorial of a number (a non-negative integer). The function accepts the number as an argument.
def factorial(n):
    if n == 0:
        return 1
    elif n>0:
        return n * factorial(n-1)
    else:
        return "Factorial is not defined for negative numbers"

a = factorial(5)
print(a)

# ANOTHER WAY WITHOUT RECURSION
def factorial(n):
    if n == 0:
        return 1
    elif n>0:
        fact = 1
        for i in range(1, n+1):
            fact = fact * i
        return fact
    else:
        return "Factorial is not defined for negative numbers"

a = factorial(6)
print(a)

# ANOTHER WAY USING THE BUILT-IN MATH MODULE
import math

def factorial(n):
    if n == 0:
        return 1
    elif n>0:
        return math.factorial(n)
    else:
        return "Factorial is not defined for negative numbers"

a = factorial(4)
print(a)

# ANOTHER WAY USING THE BUILT-IN REDUCE FUNCTION FROM FUNCTOOLS MODULE
from functools import reduce

def factorial(n):
    if n == 0:
        return 1
    elif n>0:
        return reduce(lambda x, y: x * y, range(1, n+1))
    else:
        return "Factorial is not defined for negative numbers"

a = factorial(3)
print(a)

