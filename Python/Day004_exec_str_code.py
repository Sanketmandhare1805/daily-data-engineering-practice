#Q18. Write a Python program to execute a string containing Python code. 

code = "print('Hello, World!')"
exec(code)

#or
code = """
a = 10
b = 20
print(a + b)
"""

exec(code)