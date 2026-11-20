SubQuery :
	Subquery is query inside another query.
	In subquery, First inner query get execute and then outer query get execute
		based on inner query result.

	-- Syntax :
		Select column_name1,column_name2,..,column_nameN
			from tbl_name
		Where column_name operator (
			Select column_name from tbl_name
		)

	-- Example :
		Create database DB_Stone

		Select * from tbl_sub_category

		Select * from tbl_order

		Select * from tbl_order
		Where SubCategory_Id in (
			Select SubCategory_Id from tbl_sub_category
		)

		Select * from tbl_sub_category
		Where SubCategory_Id in (
			Select SubCategory_Id from tbl_order
		)

		Select * from tbl_sub_category
		Where SubCategory_Id in (12,13,12)

		Select * from tbl_order

		Select T.Avg_Amount,T.SubCategory_Id,t.Total_Qty from (
			Select 
				SubCategory_Id,Sum(Order_Qty) as Total_Qty,
				AVG(Order_Amount) as Avg_Amount
			from tbl_order
			Group by SubCategory_Id
		) as T
		Where T.Avg_Amount > 16000

		Select * from tbl_sub_category
		Where SubCategory_Price in (
			Select AVG(SubCategory_Price) from tbl_sub_category
		)

	