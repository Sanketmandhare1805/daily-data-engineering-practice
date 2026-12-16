#Q266. Write a Python program to cast the provided value as a list if it's not one.
#Sample Output:
#<class 'list'>
#[1]
#<class 'tuple'>
#['Red', 'Green']
#<class 'set'>
#['Green', 'Red']
#<class 'dict'>
#[1, 2, 3]

value = ([(1,)],)
print(type(value))

if not isinstance(value, list):
    value = list(value)

print(type(value))
print(value)