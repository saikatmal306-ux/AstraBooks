/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.onlinebookstore.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;
import java.util.*;
import com.mycompany.onlinebookstore.model.Book;
import com.mycompany.onlinebookstore.model.User;
import com.mycompany.onlinebookstore.util.DBConnection;

/**
 *
 * @author saikat
 */
@WebServlet("/bookDetails")
public class BookDetailsServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet BookDetailsServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet BookDetailsServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        } finally {
            out.close();
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       
        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM books WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Book b = new Book();

                b.setId(rs.getInt("id"));
                b.setTitle(rs.getString("title"));
                b.setAuthor(rs.getString("author"));
                b.setImage(rs.getString("image"));
                b.setOriginal_price(rs.getDouble("original_price"));
                b.setDiscount_percent(rs.getInt("discount_percent"));
                b.setStock(rs.getInt("stock"));
                b.setRating(rs.getDouble("rating"));
                b.setDescription(rs.getString("description"));

                request.setAttribute("book", b);
            }
            
            HttpSession session = request.getSession();
User user = (User) session.getAttribute("user");

List<Integer> wishlistIds = new ArrayList<>();

if (user != null) {
    String wsql = "SELECT book_id FROM wishlist WHERE user_email=?";
    PreparedStatement wps = con.prepareStatement(wsql);
    wps.setString(1, user.getEmail());

    ResultSet wrs = wps.executeQuery();

    while (wrs.next()) {
        wishlistIds.add(wrs.getInt("book_id"));
    }
}

request.setAttribute("wishlistIds", wishlistIds);
            
            String similarSql = "SELECT * FROM books LIMIT 6";
PreparedStatement ps2 = con.prepareStatement(similarSql);
ResultSet rs2 = ps2.executeQuery();

List<Book> similarBooks = new ArrayList<>();

while (rs2.next()) {
    Book sb = new Book();
    sb.setId(rs2.getInt("id"));
    sb.setTitle(rs2.getString("title"));
    sb.setImage(rs2.getString("image"));
    similarBooks.add(sb);
}

request.setAttribute("similarBooks", similarBooks);

            request.getRequestDispatcher("bookDetails.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
        
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
