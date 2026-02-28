import pandas as pad
import psycopg2

host_name = "localhost"
user_name = "raghu"
user_password = "mypwd"
database_name = "LoanServer.LoanSchema.LoanDB"

connection = psycopg2.connect(
    host=host_name,
    database=database_name,
    user=user_name,
    password=user_password
)

qry = "select * from tblLoanData"
loandata = pd.read_sql_query(qry, SQLConn)

connection.close()
