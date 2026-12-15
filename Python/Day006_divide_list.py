#273. Write a Python program to find an element that divides a given list of integers with the same sum value.
#Sample Output:
#Original list:
#[0, 9, 2, 4, 5, 6]
#4
#Original list:
#[-4, 0, 6, 1, 0, 2]
#Element that devides the said list of integers with the same sum value:
#1
#Original list:
#[1, 2, 3, 4]
#Element that devides the said list of integers with the same sum value:
#No such element!
#Original list:
#[-4, 0, 5, 1, 0, 1]
#Element that devides the said list of integers with the same sum value:
#1

l1 = [0, 9, 2, 4, 5, 6]

for i in range(len(l1)):
    left_sum = sum(l1[:i])
    right_sum = sum(l1[i+1:])

    if left_sum == right_sum:
        print(l1[i])
        break
else:
    print("No such element!")