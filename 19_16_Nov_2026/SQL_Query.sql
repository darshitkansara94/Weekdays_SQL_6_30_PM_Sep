Category :
	category Id (PK, identity)
	Catehory_Name

Sub Category :
	SubCategory Id (PK, identity)
	Sategory Id (FK)
	SubCategory_Name
	SubCategory_Price
	SubCategory_Qty
	
Order :
	Order Id (PK, identity)
	SubCategory Id (FK)
	Order_Amount
	Order_Qty

	create table tbl_sub_category
	(
	SubCategory_Id int primary key identity (1,1),
	SubCategory_Name varchar(20),
	SubCategory_Price decimal(10,5),
	SubCategory_Qty int
	)
	create table tbl_order
	(
	Order_id int primary key identity (1,1),
	SubCategory_Id int,
	Order_Amount decimal(10,5),
	Order_Qty int

	constraint cn_subcategory foreign key (SubCategory_Id)
	references tbl_sub_category(SubCategory_Id)
	)

	insert into tbl_sub_category
(SubCategory_Name,SubCategory_Price,SubCategory_Qty) values('samsung',20000,23),
('iphone', 10000, 21), ('redmi', 15000, 19)

insert into tbl_order(SubCategory_Id,Order_Amount,Order_Qty) 
values(1,10000,19), (1, 20000,18), (3,21000,22)

select*from tbl_order
truncate table tbl_sub_category
