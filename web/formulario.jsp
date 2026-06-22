<%-- 
    Document   : formulario
    Created on : 22 jun 2026, 3:32:30 p. m.
    Author     : sick_
--%>

<%@page import="java.util.List"%>
<%@page import="modelo.Producto"%>
<%@page import="dao.ProductoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Formulario de Producto</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="ProductoServlet">🛒 Tienda Online</a>
            </div>
        </nav>

        <div class="container mt-4">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header bg-primary text-white">
                            <h4 class="mb-0">
                                <%= request.getAttribute("producto") == null
                                    || ((Producto) request.getAttribute("producto")).getId() == 0
                                    ? "➕ Nuevo Producto" : "✏️ Editar Producto"%>
                            </h4>
                        </div>
                        <div class="card-body">
                            <%
                                Producto producto = (Producto) request.getAttribute("producto");
                                String accion = (producto == null || producto.getId() == 0) ? "guardar" : "actualizar";

                                // Obtener lista de tipos
                                ProductoDAO dao = new ProductoDAO();
                                List<String> tipos = dao.listarTipos();
                            %>

                            <form action="ProductoServlet" method="post">
                                <input type="hidden" name="accion" value="<%= accion%>">

                                <% if (producto != null && producto.getId() != 0) {%>
                                <input type="hidden" name="id" value="<%= producto.getId()%>">
                                <% }%>

                                <div class="mb-3">
                                    <label for="nombre" class="form-label">Nombre del Producto</label>
                                    <input type="text" class="form-control" id="nombre" name="nombre" 
                                           value="<%= (producto != null) ? producto.getNombre() : ""%>" 
                                           required placeholder="Ej: Laptop Dell">
                                </div>

                                <div class="mb-3">
                                    <label for="precio" class="form-label">Precio</label>
                                    <input type="number" step="0.01" class="form-control" id="precio" name="precio" 
                                           value="<%= (producto != null) ? producto.getPrecio() : ""%>" 
                                           required placeholder="0.00">
                                </div>

                                <div class="mb-3">
                                    <label for="stock" class="form-label">Stock</label>
                                    <input type="number" class="form-control" id="stock" name="stock" 
                                           value="<%= (producto != null) ? producto.getStock() : ""%>" 
                                           required placeholder="0">
                                </div>

                                <div class="mb-3">
                                    <label for="idTipo" class="form-label">Tipo de Producto</label>
                                    <select class="form-select" id="idTipo" name="idTipo" required>
                                        <option value="">Seleccione un tipo...</option>
                                        <%
                                            int idTipoSeleccionado = (producto != null) ? producto.getIdTipo() : 0;
                                            for (String tipo : tipos) {
                                                String[] partes = tipo.split(":");
                                                int idTipo = Integer.parseInt(partes[0]);
                                                String nombreTipo = partes[1];
                                                String selected = (idTipo == idTipoSeleccionado) ? "selected" : "";
                                        %>
                                        <option value="<%= idTipo%>" <%= selected%>><%= nombreTipo%></option>
                                        <%
                                            }
                                        %>
                                    </select>
                                </div>

                                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                    <a href="ProductoServlet" class="btn btn-secondary">❌ Cancelar</a>
                                    <button type="submit" class="btn btn-primary">💾 Guardar</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.
