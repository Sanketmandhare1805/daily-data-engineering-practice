#Q20. Write a Python program to detect the number of local variables declared in a function. 
#Sample Output:
#3

def func():
    a = 10
    b = 20
    c = 30
    return a + b + c

print(func.__code__.co_argcount)  # Output: 0
print(func.__code__.co_nlocals)   # Output: 3