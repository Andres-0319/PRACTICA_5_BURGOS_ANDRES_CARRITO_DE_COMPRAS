package com.productos.negocio;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.productos.datos.Conexion;
import com.productos.seguridad.Producto;

public class ProductoController {
	public Producto buscarProductoPorId(int id) {
        Conexion con = new Conexion();
        String sql = "SELECT id_pr, nombre_pr, precio_pr FROM public.tb_producto WHERE id_pr = " + id;
        
        try {
            ResultSet rs = con.Consulta(sql);
            
            if (rs != null && rs.next()) {
                return new Producto(
                    rs.getInt("id_pr"),
                    rs.getString("nombre_pr"),
                    rs.getDouble("precio_pr")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}