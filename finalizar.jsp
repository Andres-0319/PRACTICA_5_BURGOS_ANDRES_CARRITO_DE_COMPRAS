<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
            <a href="carrito.jsp">🛒 Carrito</a>
            <a href="login.jsp">Login</a>
         </nav>
         
         <div class="content">
            <section class="container mt-5 mb-5 text-center">
               
               <%
                  if (session.getAttribute("carrito") != null) {
                      session.removeAttribute("carrito");
                  }
               %>
               
               <div class="card shadow p-5 border-0 mx-auto" style="max-width: 600px; border-radius: 15px;">
                  <div class="mb-4">
                     <span style="font-size: 4rem;">🎉</span>
                  </div>
                  <h3 class="text-success fw-bold mb-3">¡Pedido Procesado con Éxito!</h3>
                  <p class="text-muted fs-5">
                     Muchas gracias por tu compra. Tu orden ha sido registrada de forma correcta y nuestro equipo ya está preparando tus herramientas para embellecer tu jardín.
                  </p>
                  <hr class="my-4 text-secondary opacity-25">
                  <div class="d-grid gap-2 col-8 mx-auto">
                     <a href="productos.jsp" class="btn btn-success btn-lg shadow-sm">Volver al Catálogo</a>
                  </div>
               </div>
               
            </section>
         </div>
         
         
         
         
         
         
         
         
         
         
         
         
         <footer>
            <ul style="padding:0">
            	<!-- PONER IMAGENES DE LAS MARCAS Y ENLAZAR CON UNA CUENTA -->
               <li> <a href="https://www.facebook.com/share/18ThNtkz57/"><img src="iconos/facebook.png" width="40" height="40"></a> </li>
               <li> <a href="https://www.instagram.com/terraherramienta?igsh=MXIyZWZoY3N6YTI4MQ%3D%3D"><img src="iconos/instagram.png" width="40" height="40"></a> </li>               
               <li> <a href="https://www.tiktok.com/@terraherramienta?_r=1&_t=ZS-95qTEzOGY4q"><img src="iconos/tiktok.png" width="40" height="40"></a> </li>
            </ul>
            <p>&copy; 2026. TerraHerramienta. Todos los derechos reservados.</p>
         </footer>
      </main>
      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
   </body>
</html>