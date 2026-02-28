
with a as

(select grade,status,count(*) as cnt
 from loandata
 group by grade,status 
)

SELECT
  grade,
  SUM(
    CASE
      WHEN status = 'Charged Off' THEN cnt
      ELSE 0
    END
  ) * 100.0 / NULLIF(SUM(cnt), 0) AS bad_loan_percentage
FROM
  a
GROUP BY
  grade
  order by grade;


  CREATE TABLE tblLoanDefaults
  (
	LoanApplication Date,
	Grade varchar(10),
	Loans bigint,
	BadLoans bigint	
	)
	

	
  )
  
