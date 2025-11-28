package com.manutex.web.repo;
import com.manutex.web.model.Product;
import java.util.*;
public class ProductRepository {
  private static final Map<Integer,Product> DATA = new LinkedHashMap<>();
  static{
    DATA.put(1,new Product(1,"Polera Manutex","Polera de algodón premium",79.90));
    DATA.put(2,new Product(2,"Hilo Alpaca","Hilo de alpaca 100g",29.50));
    DATA.put(3,new Product(3,"Agujas #5","Agujas metálicas 10\" #5",15.00));
    DATA.put(4,new Product(4,"Set Crochet","Kit crochet 8 piezas",49.00));
  }
  public static List<Product> findAll(){ return new ArrayList<>(DATA.values()); }
  public static Product findById(int id){ return DATA.get(id); }
}
