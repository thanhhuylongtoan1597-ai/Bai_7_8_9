package org.example.data;

import org.example.business.Product;
import java.util.ArrayList;

public class ProductIO {

    public static ArrayList<Product> getProducts() {
        ArrayList<Product> products = new ArrayList<>();

        products.add(new Product(
                "86 (the band)",
                "86 (the band) - True Life Songs and Pictures",
                14.95));

        products.add(new Product(
                "Paddlefoot01",
                "Paddlefoot - The first CD",
                12.95));

        products.add(new Product(
                "Paddlefoot02",
                "Paddlefoot - The second CD",
                14.95));

        products.add(new Product(
                "JoeRut",
                "Joe Rut - Genuine Wood Grained Finish",
                14.95));

        return products;
    }

    public static Product getProduct(String productCode) {
        for (Product product : getProducts()) {
            if (product.getId().equals(productCode)) {
                return product;
            }
        }

        return null;
    }
}