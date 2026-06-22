<%-- 
    Document   : index
    Created on : 22 jun 2026, 3:28:55 p. m.
    Author     : sick_
--%>

<%@page import="java.util.List"%>
<%@page import="modelo.Producto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gestión de Productos</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="#">🛒 Tienda Online</a>
            </div>
        </nav>

        <div class="container mt-4">
            <h1 class="mb-4">📦 Lista de Productos</h1>

            <a href="ProductoServlet?accion=nuevo" class="btn btn-primary mb-3">
                ➕ Nuevo Producto
            </a>

            <%
                List<Producto> productos = (List<Producto>) request.getAttribute("productos");
                String tipoActual = "";
                boolean primeraVez = true;

                if (productos != null && !productos.isEmpty()) {
                    for (Producto p : productos) {
                        // Si cambió el tipo, cerrar tarjeta anterior y abrir nueva
                        if (!p.getTipo().equals(tipoActual)) {
                            // Cerrar tarjeta anterior si no es la primera
                            if (!primeraVez) {
            %>
        </tbody>
    </table>
</div>
</div>
<%
    }
    primeraVez = false;
    tipoActual = p.getTipo();
%>
<div class="card mb-4">
    <div class="card-header bg-success text-white">
        <h5 class="mb-0">📂 <%= tipoActual%></h5>
    </div>
    <div class="card-body p-0">
        <table class="table table-striped table-hover mb-0">
            <thead class="table-light">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Precio</th>
                    <th>Stock</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                    }
                %>
                <tr>
                    <td><%= p.getId()%></td>
                    <td><%= p.getNombre()%></td>
                    <td>$<%= String.format("%,.2f", p.getPrecio())%></td>
                    <td><%= p.getStock()%></td>
                    <td>
                        <a href="ProductoServlet?accion=editar&id=<%= p.getId()%>" 
                           class="btn btn-warning btn-sm">✏️ Editar</a>
                        <a href="ProductoServlet?accion=eliminar&id=<%= p.getId()%>" 
                           class="btn btn-danger btn-sm" 
                           onclick="return confirm('¿Eliminar?')">️ Eliminar</a>
                    </td>
                </tr>
                <%
                    }

                    // Cerrar la última tarjeta
                    if (!primeraVez) {
                %>
            </tbody>
        </table>
    </div>
</div>
<%
    }
} else {
%>
<div class="alert alert-info">
    No hay productos registrados. <a href="ProductoServlet?accion=nuevo">Agregar el primero</a>
</div>
<%
    }
%>
</div>
</body>
</html>