/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.onlinebookstore.servlet;

import com.mycompany.onlinebookstore.util.DBConnection;
import com.mycompany.onlinebookstore.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

/**
 *
 * @author saikat
 */
@WebServlet("/wishlist")
public class WishlistServlet extends HttpServlet {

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
            out.println("<title>Servlet WishlistServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet WishlistServlet at " + request.getContextPath() + "</h1>");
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
        processRequest(request, response);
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
         HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int bookId = Integer.parseInt(request.getParameter("bookId"));

        try {
            Connection con = DBConnection.getConnection();

            // check if already exists
            String checkSql = "SELECT * FROM wishlist WHERE user_email=? AND book_id=?";
            PreparedStatement checkPs = con.prepareStatement(checkSql);
            checkPs.setString(1, user.getEmail());
            checkPs.setInt(2, bookId);

            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                // remove (toggle)
                String deleteSql = "DELETE FROM wishlist WHERE user_email=? AND book_id=?";
                PreparedStatement deletePs = con.prepareStatement(deleteSql);
                deletePs.setString(1, user.getEmail());
                deletePs.setInt(2, bookId);
                deletePs.executeUpdate();
            } else {
                // add
                String insertSql = "INSERT INTO wishlist(user_email, book_id) VALUES (?,?)";
                PreparedStatement insertPs = con.prepareStatement(insertSql);
                insertPs.setString(1, user.getEmail());
                insertPs.setInt(2, bookId);
                insertPs.executeUpdate();
            }

            String referer = request.getHeader("referer");

            if (referer != null) {
                response.sendRedirect(referer);
            } else {
                response.sendRedirect("books");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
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
