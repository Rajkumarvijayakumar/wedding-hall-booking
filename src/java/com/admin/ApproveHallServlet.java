package com.admin;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class ApproveHallServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String hallId = request.getParameter("hallId");

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE halls SET status='APPROVED' WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(hallId));
            ps.executeUpdate();

            response.sendRedirect("AdminPendingHallsServlet");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}