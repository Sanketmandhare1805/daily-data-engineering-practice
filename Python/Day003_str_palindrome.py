#12. Write a Python function that checks whether a passed string is a palindrome or not. 
#Note: A palindrome is a word, phrase, or sequence that reads the same backward as forward, e.g., # madam or nurses run.

def is_palindrome(s):
    s = s.replace(" ", "").lower()
    return s == s[::-1]

a = is_palindrome("madam")
print(a)  # True