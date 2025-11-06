<%@ page import ="java.sql.*" %>

<%!
Connection con;
PreparedStatement pst;
String url = "jdbc:mysql://localhost:3306/mydb";
String userName = "root";
String password = "Ayush@3662";
public void jspInit() {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, userName, password);
        String query = "insert into account(accNo, lastName, firstName, balance) values(?, ?, ?, ?)";
        pst = con.prepareStatement(query);
    } catch(SQLException | ClassNotFoundException e) {
        e.printStackTrace();
    }
}
public void jspDestroy() {
    try {
        pst.close();
        con.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
}
%>

<%
int accNo = Integer.parseInt(request.getParameter("accNo"));
String lastName = request.getParameter("lastName");
String firstName = request.getParameter("firstName");
int balance = Integer.parseInt(request.getParameter("balance"));
pst.setInt(1, accNo);
pst.setString(2, lastName);
pst.setString(3, firstName);
pst.setInt(4, balance);
int x = pst.executeUpdate();
if(x > 0) {
    out.println("Welcome "+firstName);
    out.println("Your account is opened successfully");
} else {
    out.println("Sorry "+firstName+". Can't open your account right now!!");
}
%>

<%@ include file="openaccount.html" %>