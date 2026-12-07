# 7. Write a Python function that accepts a string and counts the number of upper and lower case letters. 
#Sample String : 'The quick Brow Fox'
#Expected Output :
#No. of Upper case characters : 3
#No. of Lower case Characters : 12

def count_upper_lower(p):
    a = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    b = "abcdefghijklmnopqrstuvwxyz"

    upper = lower = 0

    for i in p:
        if i in a:
            upper += 1
        elif i in b:
            lower += 1

    return upper, lower

a = "The quick laijg GOIJnlj"
b, c = count_upper_lower(a)

print("Upper:", b)
print("Lower:", c)

# another way to do it is using the built-in isupper() and islower() methods
def count_upper_lower(p):
    upper = lower = 0

    for i in p:
        if i.isupper():
            upper += 1
        elif i.islower():
            lower += 1

    return upper, lower

a = "The quick Brow Fox"
b, c = count_upper_lower(a)

print("Upper:", b)
print("Lower:", c)

# another way to do it is using the built-in filter() function
def count_upper_lower(p):
    upper = len(list(filter(str.isupper, p)))
    lower = len(list(filter(str.islower, p)))

    return upper, lower

# another way to do it is using the built-in sum() function
def count_upper_lower(p):
    upper = sum(1 for i in p if i.isupper())
    lower = sum(1 for i in p if i.islower())

    return upper, lower

