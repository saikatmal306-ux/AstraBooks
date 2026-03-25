/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.onlinebookstore.model;

public class Book {

    private int id;
    private String title;
    private String author;
    private int stock;
    private String image;
    private double original_price;
    private int discount_percent;
    private String category;
    private double rating;
    private String description;

    public Book(){}

    public Book(int id,String title,String author,int stock,String image,double original_price,int discount_percent,String category,double rating,String description){
        this.id=id;
        this.title=title;
        this.author=author;
        this.stock=stock;
        this.image=image;
        this.original_price=original_price;
        this.discount_percent=discount_percent;
        this.category=category;
        this.rating=rating;
        this.description=description;
    }

    public int getId(){
        return id;
    }

    public void setId(int id){
        this.id=id;
    }

    public String getTitle(){
        return title;
    }

    public void setTitle(String title){
        this.title=title;
    }

    public String getAuthor(){
        return author;
    }

    public void setAuthor(String author){
        this.author=author;
    }

    public int getStock(){
        return stock;
    }

    public void setStock(int stock){
        this.stock=stock;
    }

    public String getImage(){
        return image;
    }

    public void setImage(String image){
        this.image=image;
    }
    
    public double getOriginal_price() {
    return original_price;
}

    public void setOriginal_price(double original_price) {
        this.original_price = original_price;
    }

    public int getDiscount_percent() {
        return discount_percent;
    }

    public void setDiscount_percent(int discount_percent) {
        this.discount_percent = discount_percent;
    }
    
    public String getCategory() {
    return category;
}

    public void setCategory(String category) {
    this.category = category;
    }
    
   public double getRating() {
    return rating;
}

    public void setRating(double rating) {
    this.rating = rating;
    }

    public String getDescription() {
    return description;
}

    public void setDescription(String description) {
        this.description = description;
    }
}

