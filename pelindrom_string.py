#pelindrom 
a = "naman"
b = "naman" 
'''
for i in range(len(a)): #0-len(a)-1
    print(i)

for i in range(len(a)):
    print(a[i])

for i in a: #(divyanshi)
    print(i)
'''   

str1 = "" 
for i in range(len(a)): 
    str1 = a[i] + str1 #--> str = d +  " " -----> str = d 
print(str1)
    
'''i =0, --> 'd'
    str = a[i] + str --> str = d +  " " -----> str = d 
    
    i=1, 'i'
    str = 'i' + 'd' --> 'id' 
    
    i=2, 'v'
    str = 'v'+ 'id'-->'vid'
    -----
    i = 8, 
    str = yvid, ayvid, nayvid, snayvid, hsnayvid, ihsnayvid (8)
    '''
str2 = ""
for i in range(len(a)):
    str2 = str2 + a[i]
print(str2)

if str1 == str2 :
    print("Palindrome")
else :
    print("Not Palindrome")
    
#way 02
a = "naman"
flag = 1 
for i in range(len(a)):
    if a[i] == a[len(a)-1-i]:
        pass
    else :
        flag = 0
        break 
if flag == 1:
    print('yes')
else:
    print('no')       

    
p = a[0:len(a)]
q = a[: : -1]
if p==q:
    print('yayy')
else :
    print('nayy')
    
print(reversed(a))

#1. what is python 
#2. Data type 
    #    list