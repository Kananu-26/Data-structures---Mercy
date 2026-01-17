#creating a vector that has names, age and whether its a child.Vectors are one dimensional row of values following each other, they must be of the same type thus cannot be mixed.
#Factors are similar to vectors but they contain numbers that can only have specific number of levels eg gender can be male or female or when looking at the statistics of deaths in an hospital we can have patients that have died or not
#Data frames have rows and columns. The rows are the different observations and the columns are the variables. Thougheach column must have a specific data type.
#List can have different data types like vectors and factors and each can have different lenghts.
#Matrix is a two dimensional version of a vector with rows and columns and only one data type can be stored at a time.
#NOW LETS CREATE A VECTOR.It has names, ages and whether they are children and these are our variables thus they will be our columns,but the specific people in this data set will be our observations.
name<-c("Anne","Peter","Frank","Julia","Catherine")
age<-c(28,30,21,39,35)
child<-c(FALSE,TRUE,TRUE,FALSE,TRUE)
#Calling the data frame function
my_data<-data.frame(name,age,child)
my_data
#Practice exercise from the notes
cats <- data.frame(coat = c("calico", "black", "tabby"),
                   weight = c(2.1, 5.0, 3.2),
                   likes_catnip = c(1, 0, 1))
#Alternatively I can write them as vectors and later combine them into a dataframe as shown below.
coat<-c("calico","black","tabby")
weight<-c(2.1,5.0,3.2)
likes_catnip<-c(1,0,1)
cats<-data.frame(coat,weight,likes_catnip)
cats
#Saving our data frame which is cats as csv.
#write.csv() saves dataframes as csv.
#x=cats is the dataframe I am saving.
#file = "data/feline-data.csv"This is the file path where data/" is the folder and feline-data.csv is the file name.
dir.create("data")#Create the file.
write.csv(my_data, file = "data/my_data.csv", row.names = FALSE)
list.files("data")
getwd()#To get my saved folder pathe
# To get the number of rows and columns in my dataframe we us the dimensions function which displays rows as the first dimension and column as the second.
dim(cats)# For the cats data frame we have 3 rows and 3 colums.
dim(my_data)# for my_data data frame we have 5 rows and 3 columns.
#Strucure to inspect our data frame
str(cats)
#Referencing rows and columns I will get the name of the dataframe and into brackets I input the row followed by the column number I want.
my_data[4,3]
#To get rows or columns using number we type the dataframe name[]the row and the column number we want
cats[2,3]
#To get enire rows or columns ex column we type the dataframe name open brackets{1,}this gives all the columns in that row.
my_data[1,]
#to get specific row numbers []c(the manay row numbers you want separeted by a comma),[]it will give you all the columns in that row.
my_data[c(1,2,3),]
#getting columns using names. Dataframe["name of the column we want"].It will return a vector with all the values under the column.
my_data["age"]
#alternatively we can use the dollar sign to avoid using the name with quotes.
my_data$age
#to get multiple columns with column names.
my_data[ ,c("age","child")]




                   
                   