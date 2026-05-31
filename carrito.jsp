<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.productos.seguridad.DetalleCarrito" %>
<!DOCTYPE html>
<html>
   <head>
      <meta charset="UTF-8">
      <title>TerraHerramienta</title>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
      <link href="css/estilos.css" rel="stylesheet" type="text/css"/>
   </head>
   <body>
      <main>
         <header>
         	<img src="logo/logo.jpg" width="150" height="100"/>
            <h1>TerraHerramienta</h1>
            <h2 class="destacado">Venta de Herramientas para embellecer tu jardin.</h2>
            <h4 id="favorito">Todo al alcance de tus bolsillos.</h4>
         </header>
         <nav>
		 	<a href="productos.jsp">Productos</a>
		 	<a href="servicios.jsp">Servicios</a>
		 	<a class="active" href="carrito.jsp">🛒 Carrito</a>
		 	<a href="login.jsp">Login</a>
		 </nav>
         
         <div class="content">
            <section class="container mt-4">
               <article class="card p-4 shadow">
                  <h3 class="mb-4 text-success">🛒 Tu Carrito de Compras</h3>
                  
                  <table class="table table-striped align-middle">
                     <thead class="table-dark">
                        <tr>
                           <th>Producto / Herramienta</th>
                           <th>Precio Unitario</th>
                           <th>Cantidad</th>
                           <th>Subtotal</th>
                        </tr>
                     </thead>
                     <tbody>
                        <%
                            // Recuperamos la lista del carrito desde la sesión nativa
                            List<DetalleCarrito> carrito = (List<DetalleCarrito>) session.getAttribute("carrito");
                            double total = 0;
                            if (carrito != null && !carrito.isEmpty()) {
                                for (DetalleCarrito item : carrito) {
                                    total += item.getSubtotal();
                        %>
                        <tr>
                           <td><strong><%= item.getProducto().getNombre() %></strong></td>
                           <td>$<%= String.format("%.2f", item.getProducto().getPrecio()) %></td>
                           <td><span class="badge bg-secondary p-2"><%= item.getCantidad() %></span></td>
                           <td class="text-primary fw-bold">$<%= String.format("%.2f", item.getSubtotal()) %></td>
                        </tr>
                        <% 
                                }
                            } else {
                        %>
                        <tr>
                           <td colspan="4" class="text-center text-muted py-4">El carrito de compras está vacío.</td>
                        </tr>
                        <% } %>
                     </tbody>
                  </table>
                  
                  <div class="d-flex justify-content-between align-items-center mt-4">
                     <h4 class="text-danger">Total a Pagar: $<%= String.format("%.2f", total) %></h4>
                     <div>
                        <a href="productos.jsp" class="btn btn-outline-secondary">Seguir Comprando</a>
                        <a href="finalizar.jsp" class="btn btn-success <%= (carrito == null || carrito.isEmpty()) ? "disabled" : "" %>">Proceder al Pago</a>
                     </div>
                  </div>
               </article>
            </section>
         </div>
         
         <footer>
            <ul style="padding:0">
            	<!-- PONER IMAGENES DE LAS MARCAS Y ENLAZAR CON UNA CUENTA -->
               <li> <a href="https://www.facebook.com/share/18ThNtkz57/"><img src="iconos/facebook.png" width="40" height="40"></a> </li>
               <li> <a href="https://www.instagram.com/terraherramienta?igsh=MXIyZWZoY3N6YTI4MQ=="><img src="iconos/instagram.png" width="40" height="40"></a> </li>               
               <li> <a href="https://www.tiktok.com/@terraherramienta?_r=1&_t=ZS-95qTEzOGY4q"><img src="iconos/tiktok.png" width="40" height="40"></a> </li>
            </ul>
            <p>&copy; 2026. TerraHerramienta. Todos los derechos reservados.</p>
         </footer>
      </main>
      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
   </body>
</html>