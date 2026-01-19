                                # SQL JOINS
                                
# Create table Customers

CREATE TABLE Customers (
    CustomerID INT,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

insert into customers (CustomerID ,CustomerName , City)
values (1, 'John Smith' , 'New York' ),
	   (2 , 'Mary Johnson' , 'Chicago'),
	   (3 , 'Peter Adams' , 'Los Angeles'),
       (4 , 'Nancy Miller' , 'Houston'),
       (5 , 'Robert White' , 'Miami');
       
# Create table Orders  
     
CREATE TABLE orders (
    OrderID INT,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL
);
 
 insert into orders (OrderID ,CustomerID , OrderDate ,Amount )
 
 values (101 , 1 , '2024-10-01' , 250),
		(102 , 2 , '2024-10-05' , 300),
        (103 , 1, '2024-10-07' , 150),
		(104 , 3 , '2024-10-10' , 450),
		(105 , 6 , '2024-10-12' , 400);
   
# Create table Payments

CREATE TABLE Payments (
    PaymentID CHAR(4),
    CustomerID INT,
    PaymentDate DATE,
    Amount DECIMAL
);

INSERT INTO Payments (PaymentID , CustomerID , PaymentDate ,Amount)
VALUES 
       ('P001' , 1 , '2024-10-02' , 250),
       ('P002' , 2 , '2024-10-06' , 300),
       ('P003' , 3 , '2024-10-11' , 450),
       ('P004' , 4 , '2024-10-15' , 200);
          
CREATE TABLE Employees (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    ManagerID INT
);
                         
 INSERT INTO Employees (EmployeeID , EmployeeName , ManagerID)
 
VALUES  (1 , 'Alex Green' , null),
         (2 , 'Brian Lee' , 1),
         (3 , 'Carol Ray' , 1),
         (4 , 'David Kim' , 2),
         (5 , 'Eva Smith' , 2);
 

# Question 1.Retrieve all customers who have placed at least one order.

SELECT DISTINCT
    C.CustomerName
FROM
    customers AS C
        JOIN
    orders AS O ON C.CustomerID = O.CustomerID
WHERE
    O.CustomerID = C.CustomerID;
 
 # Question 2. Retrieve all customers and their orders, including customers who have not placed any orders.

SELECT 
    C.CustomerName, 
    O.OrderID, 
    O.OrderDate
FROM
    customers AS C
        LEFT JOIN
    orders AS O ON C.CustomerID = O.CustomerID;
    
# Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknowncustomers
    
SELECT 
    O.orderID, C.CustomerID, C.customerName,  O.amount
FROM
    orders AS O
        LEFT JOIN
    customers AS C ON C.customerId = O.CustomerID;

# Question 4. Display all customers and orders, whether matched or not.

SELECT 
    *
FROM
    Customers AS C
        LEFT JOIN
    Orders AS O ON C.CustomerID = O.CustomerID;
    
# Question 5. Find customers who have not placed any orders
    
SELECT 
    C.customerName
FROM
    customers AS C
        LEFT JOIN
    Orders AS O ON C.CustomerID = O.CustomerID
WHERE
    O.customerID IS NULL;
    
#  Question 6. Retrieve customers who made payments but did not place any orders.

SELECT 
   distinct C.CustomerName , P.amount AS Payment_made, O.orderID
FROM
    customers C
        LEFT JOIN
    Payments P ON C.CustomerID = P.CustomerID
        LEFT JOIN
    orders AS O ON C.CustomerID = O.CustomerID
WHERE
    O.CustomerID IS NULL and P.amount is not null;
  
# Question 7. Generate a list of all possible combinations between Customers and Orders.

SELECT 
    C.CustomerName, 
    O.OrderID
FROM Customers as C
CROSS JOIN Orders as O;


# Question 8. Show all customers along with order and payment amounts in one table.

SELECT DISTINCT
    C.CustomerName, O.orderID, P.amount
FROM
    customers C
        JOIN
    orders O ON C.CustomerID = O.CustomerID
        JOIN
    payments P ON O.CustomerID = P.CustomerID;

# Question 9. Retrieve all customers who have both placed orders and made payments. 

SELECT DISTINCT
    C.CustomerName
FROM
    customers C
        JOIN
    orders O ON C.CustomerID = O.CustomerID
        JOIN
    payments P ON O.CustomerID = P.CustomerID
WHERE
    O.orderID IS NOT NULL
        AND P.amount IS NOT NULL;


 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
       
     