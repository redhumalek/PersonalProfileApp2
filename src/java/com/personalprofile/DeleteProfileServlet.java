package com.personalprofile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteProfileServlet")
public class DeleteProfileServlet extends HttpServlet {

    private static final String DB_URL =
        "jdbc:derby://localhost:1527/student_profiles";
    private static final String DB_USER = "app";
    private static final String DB_PASS = "app";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentId = request.getParameter("studentId");

        if (studentId != null && !studentId.isEmpty()) {
            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

                String sql = "DELETE FROM profiles WHERE studentId = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, studentId);

                ps.executeUpdate();

                ps.close();
                conn.close();

            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Redirect back to viewProfiles.jsp
        response.sendRedirect("viewProfiles.jsp");
    }
}