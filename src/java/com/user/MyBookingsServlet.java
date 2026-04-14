package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/MyBookingsServlet")
public class MyBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> bookings = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            HttpSession session = request.getSession();

// 🔥 correct key use
String user = (String) session.getAttribute("userName");

System.out.println("SESSION USER: " + user);

String sql = "SELECT b.hall_id, b.booking_date, b.guest_count, b.status, " +
             "b.total_amount, b.advance_amount, b.balance_amount, " +
             "h.location, h.amount " +
             "FROM bookings b " +
             "JOIN halls h ON b.hall_id = h.id " +
             "WHERE LOWER(b.user_name)=LOWER(?)";

PreparedStatement ps = con.prepareStatement(sql);
ps.setString(1, user);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String[] row = new String[9];

                row[0] = rs.getString("hall_id");        // hall
                row[1] = rs.getString("booking_date");   // date
                row[2] = rs.getString("guest_count");    // guests
                row[3] = rs.getString("status");         // status
                row[4] = rs.getString("total_amount");   // total
                row[5] = rs.getString("advance_amount"); // advance
                row[6] = rs.getString("balance_amount"); // balance
                row[7] = rs.getString("location");       // location
                row[8] = rs.getString("amount");         // hall amount

                bookings.add(row);
            }

            request.setAttribute("bookings", bookings);
            RequestDispatcher rd = request.getRequestDispatcher("my_booking.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}