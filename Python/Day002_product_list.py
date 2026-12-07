# Q3. Write a Python function to multiply all the numbers in a list. 
#Sample List : (8, 2, 3, -1, 7)
#Expected Output : -336

def list_product(l):
    tot = 1
    for i in l:
        tot = tot*i
    return tot

l1 = list_product([8, 2, 3, -1, 7])
print(l1)

# another way to do it is using the built-in reduce function from functools module
from functools import reduce

def list_product(l):
    return reduce(lambda x, y: x * y, l)

l1 = list_product([8, 2, 3, -1, 7])
print(l1)   

