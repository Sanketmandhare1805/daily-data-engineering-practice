#Q19. Write a Python program to access a function inside a function. 

def outer_function():
    def inner_function():
        return "Hello from inner function!"
    return inner_function()

# Call the outer function and print the result
print(outer_function())