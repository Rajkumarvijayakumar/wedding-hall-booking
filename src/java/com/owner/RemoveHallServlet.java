package com.owner;

import com.db.DBConnection;
import java.io.File;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class RemoveHallServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("ownerId") == null) {
            response.sendRedirect("owner-login.jsp");
            return;
        }

        int ownerId = (Integer) session.getAttribute("ownerId");
        String hallIdStr = request.getParameter("hallId");

        if (hallIdStr == null) {
            response.sendRedirect("ManageHallServlet");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            int hallId = Integer.parseInt(hallIdStr);

            con = DBConnection.getConnection();

            // 🔥 Step 1: Get image names before delete
            String selectSQL = "SELECT hall_image, sitting_image, dining_image, parking_image FROM halls WHERE id=? AND owner_id=?";
            ps = con.prepareStatement(selectSQL);
            ps.setInt(1, hallId);
            ps.setInt(2, ownerId);
            rs = ps.executeQuery();

            String uploadPath = System.getProperty("java.io.tmpdir")
                    + File.separator + "hall_uploads";

            if (rs.next()) {

                deleteImage(uploadPath, rs.getString("hall_image"));
                deleteImage(uploadPath, rs.getString("sitting_image"));
                deleteImage(uploadPath, rs.getString("dining_image"));
                deleteImage(uploadPath, rs.getString("parking_image"));
            }

            rs.close();
            ps.close();

            // 🔥 Step 2: Delete hall from DB
            String deleteSQL = "DELETE FROM halls WHERE id=? AND owner_id=?";
            ps = con.prepareStatement(deleteSQL);
            ps.setInt(1, hallId);
            ps.setInt(2, ownerId);

            ps.executeUpdate();

            response.sendRedirect("ManageHallServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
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

    private void deleteImage(String uploadPath, String fileName) {
        if (fileName == null) return;

        File file = new File(uploadPath + File.separator + fileName);
        if (file.exists()) {
            file.delete();
        }
    }
}