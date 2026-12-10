package entity;

public class Products {
    private int ID;
    private String name;
    private String description;
    private String color;
    private String size;
    private double price;

    public Products(int ID, String name, String description, String color, String size, double price) {
        this.ID = ID;
        this.name = name;
        this.description = description;
        this.color = color;
        this.size = size;
        this.price = price;
    }
    
    public Products(int ID, String name, String color, String size, double price) {
        this.ID = ID;
        this.name = name;
        this.color = color;
        this.size = size;
        this.price = price;
    }

    public int getID() {
        return ID;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public String getColor() {
        return color;
    }

    public String getSize() {
        return size;
    }

    public double getPrice() {
        return price;
    }


    public void setColor(String color) {
        this.color = color;
    }

    public void setSize(String size) {
        this.size = size;
    }

    public void setPrice(double price) {
        this.price = price;
    }


    @Override
    public String toString() {
        return "Product{" + "ID=" + ID + ", name=" + name + ", description=" + description + ", color=" + color + ", size=" + size + ", price=" + price + '}';
    }   

    public void setName(String name) {
        this.name = name;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }

}
