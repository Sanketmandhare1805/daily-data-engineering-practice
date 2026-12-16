#Q276. Write a Python program to find the largest odd number in a given list of integers.
#Sample Data:
#([0, 9, 2, 4, 5, 6]) -> 9
#([-4, 0, 6, 1, 0, 2]) -> 1
#([1, 2, 3]) -> 3
#([-4, 0, 5, 1, 0, 1]) -> 5

l1 = [0, 9, 2, 4, 5, 6]
l2 = []
for i in l1:
    if i%2 == 0:
        continue
    else:
        l2.append(i)
largest = max(l2)
print("largest odd no. : ", largest)
