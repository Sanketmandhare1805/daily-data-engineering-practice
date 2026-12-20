#258. Write a Python program to create a flat list of all the keys in a flat dictionary.
# Sample Output:
# Original directory elements:
# {'Laura': 10, 'Spencer': 11, 'Bridget': 9, 'Howard ': 10}
# Flat list of all the keys of the said dictionary:
# ['Laura', 'Spencer', 'Bridget', 'Howard ']

d = {'Laura': 10, 'Spencer': 11, 'Bridget': 9, 'Howard ': 10}
keys_list = list(d.keys())
print(keys_list)

#or another method
key_lst = []
for k in d.keys():
    key_lst.append(k)
print(key_lst)