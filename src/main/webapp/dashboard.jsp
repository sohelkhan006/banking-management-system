<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<%
int customers=0, accounts=0, txns=0;
try(Connection con=getConnection();Statement st=con.createStatement()){
 try(ResultSet rs=st.executeQuery("SELECT COUNT(*) FROM customers")){rs.next();customers=rs.getInt(1);}
 try(ResultSet rs=st.executeQuery("SELECT COUNT(*) FROM accounts")){rs.next();accounts=rs.getInt(1);}
 try(ResultSet rs=st.executeQuery("SELECT COUNT(*) FROM transactions")){rs.next();txns=rs.getInt(1);}
}catch(Exception e){}
%>
<!DOCTYPE html><html><head><title>Dashboard</title><link rel="stylesheet" href="assets/css/style.css"></head><body>
<%@ include file="includes/header.jsp" %><div class="container"><h1>Dashboard</h1>
<div class="stats"><div class="stat">Customers<strong><%=customers%></strong></div><div class="stat">Accounts<strong><%=accounts%></strong></div><div class="stat">Transactions<strong><%=txns%></strong></div></div>
<div class="card"><h2>Quick Actions</h2><div class="actions"><a class="btn" href="customer-add.jsp">Add Customer</a><a class="btn" href="account-add.jsp">Create Account</a><a class="btn" href="deposit.jsp">Deposit</a><a class="btn" href="withdraw.jsp">Withdraw</a></div></div>
</div></body></html>
