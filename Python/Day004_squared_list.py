#Q16. Write a Python function to create and print a list where the values are the squares of 
# # numbers between 1 and 30 (both included). 

def squared_list():
    # Create a list of squares using list comprehension
    squares = [x**2 for x in range(1, 31)]
    
    # Print the list of squares
    print(squares)

# Call the function to see the output
squared_list()