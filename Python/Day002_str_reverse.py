#Q4. Write a Python program to reverse a string. 
#Sample String : "1234abcd"
#Expected Output : "dcba4321"

def reverse_str(s):
    a = ""
    for i in s:
        a = i+a
    return a

a = reverse_str("1234abcd")
print(a)

# another way to do it is using the built-in reversed function
def reverse_str(s):
    return ''.join(reversed(s))

a = reverse_str("1234abcd")
print(a)

# another way to do it is using the slicing method
def reverse_str(s):
    a = s[::-1]
    return a

a = reverse_str("1234abcd")
print(a)