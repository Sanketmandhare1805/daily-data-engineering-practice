#Q2. 2. Write a Python program to create a function that takes one argument, and that argument will be multiplied with an unknown given number.
#Sample Output:
#Double the number of 15 = 30
#Triple the number of 15 = 45
#Quadruple the number of 15 = 60
#Quintuple the number 15 = 75


a = lambda x, y: x * y

print("Double the number of 15 =", a(15, 2))
print("Triple the number of 15 =", a(15, 3))
print("Quadruple the number of 15 =", a(15, 4))
print("Quintuple the number of 15 =", a(15, 5))
