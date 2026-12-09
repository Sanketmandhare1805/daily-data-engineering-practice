#10. Write a Python program to print the even numbers from a given list. 
#Sample List : [1, 2, 3, 4, 5, 6, 7, 8, 9]
#Expected Result : [2, 4, 6, 8]

l1 =[1, 2, 3, 4, 5, 6, 7, 8, 9]
def even_list(l1):
    even = []
    for item in l1:
        if item % 2 == 0:
            even.append(item)
    return even

a = even_list(l1)
print(a)