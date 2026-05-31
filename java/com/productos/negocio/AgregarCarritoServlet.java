package com.productos.negocio;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;


import com.productos.seguridad.DetalleCarrito;
import com.productos.seguridad.Producto;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AgregarCarrito")
public class AgregarCarritoServlet extends HttpServlet{
	private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int idProducto = Integer.parseInt(request.getParameter("idProducto"));
        int cantidad = Integer.parseInt(request.getParameter("cantidad"));

        ProductoController pc = new ProductoController();
        Producto prod = pc.buscarProductoPorId(idProducto);

        if (prod != null) {
            HttpSession session = request.getSession();
            List<DetalleCarrito> carrito = (List<DetalleCarrito>) session.getAttribute("carrito");

            if (carrito == null) {
                carrito = new ArrayList<>();
                session.setAttribute("carrito", carrito);
            }

            boolean existe = false;
            for (DetalleCarrito item : carrito) {
                if (item.getProducto().getId() == prod.getId()) {
                    item.setCantidad(item.getCantidad() + cantidad);
                    existe = true;
                    break;
                }
            }

            if (!existe) {
                carrito.add(new DetalleCarrito(prod, cantidad));
            }
            response.sendRedirect("carrito.jsp");
        }else {
            response.sendRedirect("productos.jsp?error=ProductoNoEncontrado");
        }
    }
}