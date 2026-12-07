# Q2. Write a Python function to sum all the numbers in a list. 
#Sample List : (8, 2, 3, 0, 7)
#Expected Output : 20

def list_sum(l):
    total = 0

    for i in l:
        total = total + i

    return total

b = list_sum([8, 2, 3, 0, 7])
print(b)

# another way to do it is using the built-in sum function

def list_sum(l):
    return sum(l)

b = list_sum([8, 2, 3, 0, 7])
print(b)