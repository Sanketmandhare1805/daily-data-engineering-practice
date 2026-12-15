#274. Write a Python program to count the lowercase letters in a given list of words.
#Sample Data:
#(["Red", "Green", "Blue", "White"]) -> 13
#(["SQL", "C++", "C"]) -> 0


l1 = ["Red", "Green", "Blue", "White"]

count = 0

for word in l1:
    for ch in word:
        if ch.islower():
            count += 1

print(count)