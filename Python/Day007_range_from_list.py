#Q277. Write a Python program to calculate the largest and smallest gap between sorted elements of a list of integers.
#Sample Data:
#{1, 2 ,9, 0, 4, 6} -> 3
#{23, -2, 45, 38, 12, 4, 6} -> 15

a = [1, 2, 9, 0, 4, 6]
b = sorted(a)

gaps = []

for i in range(len(b) - 1):
    gaps.append(b[i+1] - b[i])

print("Largest gap:", max(gaps))
print("Smallest gap:", min(gaps))