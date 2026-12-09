#Q8. Write a Python function that takes a list and returns a new list with distinct elements from #the first list. 
#Sample List : [1,2,3,3,3,3,4,5]
#Unique List : [1, 2, 3, 4, 5]
l1 =[1,2,3,3,3,3,4,5]
def unique_list(l1):
    unique = []
    for item in l1:
        if item not in unique:
            unique.append(item)
    return unique

a = unique_list(l1)
print(a)
