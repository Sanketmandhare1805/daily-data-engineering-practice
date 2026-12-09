#14. Write a Python function to check whether a string is a pangram or not. 
#Note : Pangrams are words or sentences containing every letter of the alphabet at least once.
#For example : "The quick brown fox jumps over the lazy dog"

def is_pangram(s):
    alphabet = set('abcdefghijklmnopqrstuvwxyz')
    s = s.lower()
    return set(s) >= alphabet

def is_pangram2(s):
    alphabet = "abcdefghijklmnopqrstuvwxyz"
    s = s.lower()
    for letter in alphabet:
        if letter not in s:
            return False
    else:
        return True

print(is_pangram("The quick brown fox jumps over the lazy dog"))  # True
print(is_pangram2("The quick brown fox jumps over the lazy dog"))  # True
print(is_pangram2("Hello, World!"))  # False