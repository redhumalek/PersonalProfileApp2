<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.personalprofile.ProfileBean" %>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Profile Saved</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Profile Saved Successfully</h1>
    </div>

    <div class="profile-card">
        <h2><%= profile.getName() %></h2>

        <p><strong>Student ID:</strong> <%= profile.getStudentId() %></p>
        <p><strong>Program:</strong> <%= profile.getProgram() %></p>
        <p><strong>Email:</strong> <%= profile.getEmail() %></p>
        <p><strong>Year of Study:</strong> <%= profile.getStudyYear() %></p>

        <p><strong>Hobbies:</strong> <%= profile.getHobbies() %></p>

        <p><strong>About Me:</strong><br>
           <%= profile.getIntro() %>
        </p>

        <div style="margin-top:20px;">
            <a href="index.html"><button class="btn">Add New Profile</button></a>
            <a href="viewProfiles.jsp"><button class="btn">View All Profiles</button></a>
        </div>
    </div>
</div>

</body>
</html>