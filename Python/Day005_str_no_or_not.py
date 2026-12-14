#Q9. Write a Python program to check whether a given string is a number or not using Lambda.
#Sample Output:
#True
#True
#False
#True
#False
#True
#Print checking numbers:
#True
#True

a = lambda x: x.isdigit()

print(a("34"))
print(a("hello"))