#Q10. Write a Python program to create Fibonacci series up to n using Lambda.
#Fibonacci series upto 2:
#[0, 1]
#Fibonacci series upto 5:
#[0, 1, 1, 2, 3]
#Fibonacci series upto 6:
#[0, 1, 1, 2, 3, 5]
#Fibonacci series upto 9:
#[0, 1, 1, 2, 3, 5, 8, 13, 21]

from functools import reduce

fib = lambda n: reduce(
    lambda x, _: x + [x[-1] + x[-2]],
    range(n - 2),
    [0, 1]
) if n > 1 else [0] if n == 1 else []

print("Fibonacci series upto 2:")
print(fib(2))

print("Fibonacci series upto 5:")
print(fib(5))

print("Fibonacci series upto 6:")
print(fib(6))

print("Fibonacci series upto 9:")
print(fib(9))