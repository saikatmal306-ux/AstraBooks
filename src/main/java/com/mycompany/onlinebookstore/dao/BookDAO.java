/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.onlinebookstore.dao;

import com.mycompany.onlinebookstore.util.DBConnection;
import com.mycompany.onlinebookstore.model.Book;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {

    public List<Book> getAllBooks(){

        List<Book> books = new ArrayList<>();

        try{
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM books";

            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Book b = new Book();

                b.setId(rs.getInt("id"));
                b.setTitle(rs.getString("title"));
                b.setAuthor(rs.getString("author"));
                b.setStock(rs.getInt("stock"));
                b.setImage(rs.getString("image"));
                b.setOriginal_price(rs.getDouble("original_price"));
                b.setDiscount_percent(rs.getInt("discount_percent"));
                b.setCategory(rs.getString("category"));
                b.setRating(rs.getDouble("rating"));

                books.add(b);
            }
             rs.close();
             ps.close();
             con.close();


        }catch(Exception e){
            e.printStackTrace();
        }

        return books;
    }
    
    
    public List<Book> searchBooks(String keyword){

    List<Book> books = new ArrayList<>();

    try{

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM books WHERE title LIKE ? OR author LIKE ?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, "%" + keyword + "%");
        ps.setString(2, "%" + keyword + "%");

        ResultSet rs = ps.executeQuery();

        while(rs.next()){

            Book b = new Book();

            b.setId(rs.getInt("id"));
            b.setTitle(rs.getString("title"));
            b.setAuthor(rs.getString("author"));
            b.setStock(rs.getInt("stock"));
            b.setImage(rs.getString("image"));
            b.setOriginal_price(rs.getDouble("original_price"));
            b.setDiscount_percent(rs.getInt("discount_percent"));
            b.setCategory(rs.getString("category"));
            b.setRating(rs.getDouble("rating"));

            books.add(b);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return books;
    }
    
    public List<Book> getBooksByCategory(String category) {
    List<Book> list = new ArrayList<>();

    try {
        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM books WHERE book_category=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, category);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Book b = new Book();

            b.setId(rs.getInt("id"));
            b.setTitle(rs.getString("title"));
            b.setAuthor(rs.getString("author"));
            b.setImage(rs.getString("image"));
            b.setOriginal_price(rs.getDouble("original_price"));
            b.setDiscount_percent(rs.getInt("discount_percent"));
            b.setStock(rs.getInt("stock"));
            b.setRating(rs.getDouble("rating"));

            list.add(b);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}
    
    public List<Book> getBooksByType(String type) {

    List<Book> list = new ArrayList<>();

    try {
        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM books WHERE category=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, type);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Book b = new Book();

            b.setId(rs.getInt("id"));
            b.setTitle(rs.getString("title"));
            b.setAuthor(rs.getString("author"));
            b.setOriginal_price(rs.getDouble("original_price"));
            b.setDiscount_percent(rs.getInt("discount_percent"));
            b.setRating(rs.getDouble("rating"));
            b.setImage(rs.getString("image"));
            b.setStock(rs.getInt("stock"));

            list.add(b);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}
    
}

