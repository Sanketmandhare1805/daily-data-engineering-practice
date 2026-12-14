#1. Write a Python program to create a lambda function that adds 15 to a given number passed in as an argument, also create a lambda function that multiplies argument x with argument y and prints the result.
#Sample Output:
#25
#48

add_15 = lambda x:x+15
multiply_x_y = lambda x,y : x*y

a = add_15(10)
b = multiply_x_y(6,8)
print(a)  # Output: 25
print(b)  # Output: 48