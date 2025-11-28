package com.munatex.web.models;

public class Product implements java.io.Serializable {
    private int id;
    private String name;
    private String description;
    private double price;
    private String[] sizes;
    private String[] colors;
    private String image; // primary image path

    public Product(int id, String name, String description, double price,
                   String[] sizes, String[] colors, String image) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.sizes = sizes;
        this.colors = colors;
        this.image = image;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public double getPrice() { return price; }
    public String[] getSizes() { return sizes; }
    public String[] getColors() { return colors; }
    public String getImage() { return image; }
}
