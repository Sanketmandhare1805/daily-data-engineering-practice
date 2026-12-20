#259. Write a Python program to check if a given function returns True for at least one element in the list.
# Sample Output:
# False
# True
# False

a = [1, 2, 3, 4]
b = []

def check_list(lst):
    if lst:
        return True
    else:
        return False

result = check_list(a)
print(result)
print(check_list(b))