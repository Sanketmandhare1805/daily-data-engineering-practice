#Q279. Write a Python program to extract the first specified number of vowels from a given string. If the specified number is less than the number of vowels present in the string then display "n is less than the number of vowels present in the string".
#Sample Data:
#("Python", 2) -> "n is less than number of vowels present in the string."
#("Python Exercises", 3) -> "oEe"
#("aeiou") -> "AEI"

a = ("Python Exercises", 3)
b = "aeiouAEIOU"
c = ""

for i in a[0]:
    if i in b:
        c += i

if len(c) < a[1]:
    print("n is less than the number of vowels present in the string")
else:
    print(c[:a[1]])