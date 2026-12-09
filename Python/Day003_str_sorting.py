#15. Write a Python program that accepts a hyphen-separated sequence of words as input and prints the words in a hyphen-separated sequence after sorting them alphabetically. 
#Sample Items : green-red-yellow-black-white
#Expected Result : black-green-red-white-yellow

def sort_words(a):
    words = a.split('-')
    words.sort()
    return '-'.join(words)

a = sort_words("green-red-yellow-black-white")
print(a)  # black-green-red-white-yellow
