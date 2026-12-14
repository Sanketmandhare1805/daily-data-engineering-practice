#Q3 3. Write a Python program to sort a list of tuples using Lambda.
#Original list of tuples:
#[('English', 88), ('Science', 90), ('Maths', 97), ('Social sciences', 82)]
#Sorting the List of Tuples:
#[('Social sciences', 82), ('English', 88), ('Science', 90), ('Maths', 97)]

l1 = [('English', 88), ('Science', 90), ('Maths', 97), ('Social sciences', 82)]

l1 = sorted(l1, key=lambda x: x[1])

print(l1)