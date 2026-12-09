#9. Write a Python function that takes a number as a parameter and checks whether the number is #prime or not. 
#Note : A prime number (or a prime) is a natural number greater than 1 and that has no positive #divisors other than 1 and itself.

def prime(a):
    if a>1:
        for i in range(2,a/2+1):
            if (a%i)==0:
                print(a," is not a prime no.")
                break
        else:
            print(a," is a prime no.")

    else:
        print(a," is not a prime no. as it is less than or equal to 1.")