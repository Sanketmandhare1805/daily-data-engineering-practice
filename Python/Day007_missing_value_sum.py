#Q278. Write a Python program to sum the missing numbers in a given list of integers.
#Sample Data:
#([0, 3, 4, 7, 9]) -> 22
#([44, 45, 48]) -> 93
#([-7, -5, -4, 0]) -> -12

a = [0, 3, 4, 7, 9]

missing = []

for i in range(min(a), max(a) + 1):
    if i not in a:
        missing.append(i)

print("Missing numbers:", missing)
print("Sum:", sum(missing))