#Q7. Write a Python program to find if a given string starts with a given character using Lambda.
#Sample Output:
#True
#False

a = lambda x, y: x.startswith(y)

print(a("apple", "a"))
print(a("banana", "a"))