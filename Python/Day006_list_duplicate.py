#Q271. Write a Python program to check if there are duplicate values in a given flat list.
#Sample Output:
#Original list:
#[1, 2, 3, 4, 5, 6, 7]
#Check if there are duplicate values in the said given flat list:
#False
#Original list:
#[1, 2, 3, 3, 4, 5, 5, 6, 7]
#Check if there are duplicate values in the said given flat list:
#True

l1 = [1, 2, 3, 4, 5, 6, 7, 3, 5]
l2 = list(set(l1))

if len(l1) == len(l2):
    print(False)
else:
    print(True)