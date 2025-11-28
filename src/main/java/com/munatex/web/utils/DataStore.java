package com.munatex.web.utils;

import com.munatex.web.models.Product;
import java.util.*;

public class DataStore {

    private static final List<Product> PRODUCTS = new ArrayList<>();
    private static final Map<Integer, Product> BY_ID = new HashMap<>();

    static {
        loadSample();
    }

    public static List<Product> getProducts(){
        return Collections.unmodifiableList(PRODUCTS);
    }
    public static Product getProductById(int id){
        return BY_ID.get(id);
    }

    private static void add(int id, String name, String description, double price,
                            String[] sizes, String[] colors, String imagePath){
        Product p = new Product(id, name, description, price, sizes, colors, imagePath);
        PRODUCTS.add(p);
        BY_ID.put(id, p);
    }

    private static void loadSample(){
        PRODUCTS.clear(); BY_ID.clear();
        add(1, "Casaca Bomber", "Casaca bomber ligera para media estación.", 189.90,
            new String[]{"S","M","L"}, new String[]{"Negro","Azul"}, "assets/img/products/bomber.jpg");
        add(2, "Jeans Denim", "Jean denim corte recto, cómodo y versátil.", 129.50,
            new String[]{"S","M","L"}, new String[]{"Azul","Celeste"}, "assets/img/products/denim.jpg");
        add(3, "Vestido Floral", "Vestido floral ideal para primavera/verano.", 159.00,
            new String[]{"S","M","L"}, new String[]{"Rojo","Blanco"}, "assets/img/products/floral.jpg");
        add(4, "Pantalón Palazzo", "Palazzo holgado y fresco para el día a día.", 139.00,
            new String[]{"S","M","L"}, new String[]{"Beige","Negro"}, "assets/img/products/palazzo.jpg");
    }
}
