def boil(a,b):
    for i in range(a,b):
        print(f"%{i}$p" , end="|")



user_input_1 = int(input("Start: \n"))
user_input_2 = int(input("End: \n"))

boil(user_input_1,user_input_2)

