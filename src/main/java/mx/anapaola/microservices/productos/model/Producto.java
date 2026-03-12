package mx.anapaola.microservices.productos.model;

import lombok.Data;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

@Document(collection = "productos")
@Data
public class Producto {
    @Id
    private String id;
    private String nombre;
    private String descripcion;
    private double precio;
}
