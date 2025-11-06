<html>
<head>
<title>Addition</title>
</head>
<body>
<%
int num1 = Integer.parseInt(request.getParameter("num1"));
int num2 = Integer.parseInt(request.getParameter("num2"));
 %>
<h1>Sum of <%= num1 %> and <%= num2 %> is : <%= num1 + num2 %></h1>
</body>
</html>