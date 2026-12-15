<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<%
String type="WITHDRAWAL", message="", error="";
if("POST".equalsIgnoreCase(request.getMethod())){
 try{
  String number=request.getParameter("account_number");
  java.math.BigDecimal amount=new java.math.BigDecimal(request.getParameter("amount"));
  String description=request.getParameter("description");
  if(amount.compareTo(java.math.BigDecimal.ZERO)<=0 || amount.scale()>2)throw new Exception("Enter an amount greater than zero with at most two decimal places.");
  String ref="TXN"+System.currentTimeMillis();
  try(Connection con=getConnection()){
   con.setAutoCommit(false);
   try{
    int accountId;java.math.BigDecimal balance;
    try(PreparedStatement ps=con.prepareStatement("SELECT account_id,balance FROM accounts WHERE account_number=? AND status='ACTIVE' FOR UPDATE")){
     ps.setString(1,number);try(ResultSet rs=ps.executeQuery()){if(!rs.next())throw new Exception("Active account not found.");accountId=rs.getInt("account_id");balance=rs.getBigDecimal("balance");}
    }
    if("WITHDRAWAL".equals(type) && balance.compareTo(amount)<0)throw new Exception("Insufficient balance.");
    String update="DEPOSIT".equals(type)?"UPDATE accounts SET balance=balance+? WHERE account_id=?":"UPDATE accounts SET balance=balance-? WHERE account_id=?";
    try(PreparedStatement ps=con.prepareStatement(update)){ps.setBigDecimal(1,amount);ps.setInt(2,accountId);ps.executeUpdate();}
    try(PreparedStatement ps=con.prepareStatement("INSERT INTO transactions(account_id,transaction_type,amount,description,reference_number) VALUES(?,?,?,?,?)")){
     ps.setInt(1,accountId);ps.setString(2,type);ps.setBigDecimal(3,amount);ps.setString(4,description);ps.setString(5,ref);ps.executeUpdate();
    }
    con.commit();message="Transaction successful. Reference: "+ref;
   }catch(Exception e){con.rollback();throw e;}finally{con.setAutoCommit(true);}
  }
 }catch(Exception e){error=e.getMessage();}
}
%>
<!DOCTYPE html><html><head><title>Withdraw Money</title><link rel="stylesheet" href="assets/css/style.css"></head><body><%@ include file="includes/header.jsp" %>
<div class="container"><div class="card"><h1>Withdraw Money</h1>
<%if(!message.isEmpty()){%><div class="message"><%=message%></div><%}%>
<%if(!error.isEmpty()){%><div class="message error"><%=error%></div><%}%>
<form method="post"><label>Account Number</label><input name="account_number" required>
<label>Amount</label><input type="number" name="amount" min="0.01" step="0.01" required>
<label>Description</label><input name="description" maxlength="255">
<button>Submit Withdraw Money</button></form></div></div></body></html>
