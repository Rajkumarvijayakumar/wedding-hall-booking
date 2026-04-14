package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ReviewServlet")
public class ReviewServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String rating = request.getParameter("rating");
        String comment = request.getParameter("comment");

        HttpSession session = request.getSession();
        String userName = (String) session.getAttribute("userName");

        // 🔥 VALIDATION
        if (rating == null || rating.isEmpty()) {
            response.getWriter().println("Rating required ❌");
            return;
        }

        if (userName == null) {
            response.getWriter().println("User not logged in ❌");
            return;
        }

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO reviews(user_name, rating, comment) VALUES(?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, userName);
            ps.setInt(2, Integer.parseInt(rating));
            ps.setString(3, comment);

            ps.executeUpdate();

            // ✅ SUCCESS REDIRECT
            response.sendRedirect("review-success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error saving review ❌");
        }
    }
}