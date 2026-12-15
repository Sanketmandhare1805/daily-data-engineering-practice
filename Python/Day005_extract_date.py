#Q8. Write a Python program to extract year, month, date and time using Lambda.
#Sample Output:
#2020-01-15 09:03:32.744178
#2020
#1
#15
#09:03:32.744178

import datetime

now = datetime.datetime(2020, 1, 15, 9, 3, 32, 744178)

year = lambda x: x.year
month = lambda x: x.month
date = lambda x: x.day
time = lambda x: x.time()

print(now)
print(year(now))
print(month(now))
print(date(now))
print(time(now))