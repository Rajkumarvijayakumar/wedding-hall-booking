package com.owner;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.RequestDispatcher;
import javax.servlet.http.*;

public class OwnerHallDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("ownerId") == null) {
            response.sendRedirect("owner-login.jsp");
            return;
        }

        int ownerId = (Integer) session.getAttribute("ownerId");

        ArrayList<String[]> halls = new ArrayList<>();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM halls WHERE owner_id=?";

            ps = con.prepareStatement(sql);
            ps.setInt(1, ownerId);

            rs = ps.executeQuery();

            while (rs.next()) {

                String[] hall = new String[8];

                hall[0] = rs.getString("id");
                hall[1] = rs.getString("location");
                hall[2] = rs.getString("sitting_capacity");
                hall[3] = rs.getString("dining_capacity");
                hall[4] = rs.getString("ac_type");
                hall[5] = rs.getString("parking_type");
                hall[6] = rs.getString("lift");
                hall[7] = rs.getString("status");

                halls.add(hall);
            }

            request.setAttribute("halls", halls);

            RequestDispatcher rd =
                    request.getRequestDispatcher("owner-hall-details.jsp");

            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {

            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }

        }

    }
}