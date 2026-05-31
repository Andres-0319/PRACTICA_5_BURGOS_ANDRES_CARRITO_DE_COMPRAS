<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
   <head>
      <meta charset="UTF-8">
      <title>TerraHerramienta</title>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
      <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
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
            <a class="btn btn-primary text-white" href="index.jsp">Home</a>
            <a href="productos.jsp">Productos</a>
            <a href="servicios.jsp">Servicios</a>
         </nav>
                  
         <div class="container mt-5">
			 <% String err = request.getParameter("error");
	         if(err != null) { %>
	         <div class="alert alert-danger text-center shadow-sm">
		         Usuario o contraseña incorrectos. Por favor, intente de nuevo.
	         </div>
         <% } %>
         
            <div class="row align-items-center">   
               <div class="col-md-8">
                  <div class="card shadow mx-auto">
                     <div class="card-header bg-primary text-white text-center">
                        <h2 class="mb-0">Login</h2>
                     </div>
                     
                     <div class="card-body">
                        <form action="construccion_pagina.jsp" method="post" id="formLogin" class="row g-3" novalidate>					
                           <div class="col-6 text-center">
                              <label for="email" class="form-label">Correo Electrónico</label>
                              <input type="email" class="form-control" id="email" name="txtEmail" placeholder="usuario@ejemplo.com" required>
                           </div>
                           
                           <div class="col-6 text-center">
                              <label for="clave" class="form-label">Contraseña</label>
                              <input type="password" class="form-control" id="clave" name="txtClave" required>
                           </div>
                           
                           <div class="col-12 mt-4 text-center">
                              <button type="submit" class="btn btn-primary px-4">Login</button>
                              <button type="reset" class="btn btn-secondary px-4">Limpiar</button>
                           </div>
                        </form>
                     </div>
                  </div>
               </div>

               <div class="col-md-4 text-center">
                  <aside>
                     <h3>¿Aún no tienes cuenta?</h3>
                     <a href="registro.jsp" class="btn btn-success btn-lg shadow d-flex align-items-center justify-content-center mx-auto" style="max-width: 250px; gap: 10px;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" fill="currentColor" class="bi bi-person-add me-2" viewBox="0 0 16 16">
                           <path d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7m.5-5v1h1a.5.5 0 0 1 0 1h-1v1a.5.5 0 0 1-1 0v-1h-1a.5.5 0 0 1 0-1h1v-1a.5.5 0 0 1 1 0m-2-6a3 3 0 1 1-6 0 3 3 0 0 1 6 0M8 7a2 2 0 1 0 0-4 2 2 0 0 0 0 4"/>
                           <path d="M8.256 14a4.5 4.5 0 0 1-.229-1.004H3c.001-.246.154-.986.832-1.664C4.484 10.68 5.711 10 8 10q.39 0 .74.025c.226-.341.496-.65.804-.918Q8.844 9.002 8 9c-5 0-6 3-6 4s1 1 1 1z"/>
                        </svg>
                        Registrar Nuevo Usuario
                     </a>
                  </aside>
               </div>
            </div>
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
      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
   </body>
</html>