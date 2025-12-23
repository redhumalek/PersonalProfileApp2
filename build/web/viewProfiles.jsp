<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Profiles</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Student Profiles</h1>

        <!-- Search Form -->
        <form method="get">
            <input type="text" name="search"
                   placeholder="Search by Name or Student ID"
                   value="<%= request.getParameter("search") != null ?
                             request.getParameter("search") : "" %>">
            <button class="btn">Search</button>
        </form>
            
        <div style="text-align:center; margin-top:10px;">
            <a href="viewProfiles.jsp">
                <button class="btn">View All Profiles</button>
            </a>
        </div>
    </div>

<%
    String search = request.getParameter("search");

    Class.forName("org.apache.derby.jdbc.ClientDriver");
    Connection conn = DriverManager.getConnection(
        "jdbc:derby://localhost:1527/student_profiles", "app", "app");

    String sql = "SELECT * FROM profiles";
    if (search != null && !search.trim().isEmpty()) {
        sql += " WHERE name LIKE ? OR studentId LIKE ?";
    }

    PreparedStatement ps = conn.prepareStatement(sql);
    if (search != null && !search.trim().isEmpty()) {
        ps.setString(1, "%" + search + "%");
        ps.setString(2, "%" + search + "%");
    }

    ResultSet rs = ps.executeQuery();

    while (rs.next()) {
%>

    <div class="profile-card">
        <h3><%= rs.getString("name") %></h3>

        <p><strong>Student ID:</strong> <%= rs.getString("studentId") %></p>
        <p><strong>Program:</strong> <%= rs.getString("program") %></p>
        <p><strong>Email:</strong> <%= rs.getString("email") %></p>
        <p><strong>Year:</strong> <%= rs.getString("studyYear") %></p>
        <p><strong>Hobbies:</strong> <%= rs.getString("hobbies") %></p>

        <!-- Delete Button -->
        <form action="DeleteProfileServlet" method="get"
              onsubmit="return confirm('Are you sure you want to delete this profile?');">
            <input type="hidden" name="studentId"
                   value="<%= rs.getString("studentId") %>">
            <button class="btn" style="background:#c0392b;">Delete Profile</button>
        </form>
    </div>

<%
    }
    rs.close();
    ps.close();
    conn.close();
%>

    <div style="text-align:center; margin:20px;">
        <a href="index.html"><button class="btn">Add New Profile</button></a>
    </div>

</div>

</body>
</html>