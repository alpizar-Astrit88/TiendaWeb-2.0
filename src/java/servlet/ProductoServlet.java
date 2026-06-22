package servlet;

import dao.ProductoDAO;
import modelo.Producto;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    private ProductoDAO productoDAO;

    @Override
    public void init() throws ServletException {
        productoDAO = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            listarProductos(request, response);
        } else {
            switch (accion) {
                case "nuevo" ->
                    mostrarFormulario(request, response, null);
                case "editar" ->
                    mostrarEditar(request, response);
                case "eliminar" ->
                    eliminar(request, response);
                default ->
                    listarProductos(request, response);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("guardar".equals(accion)) {
            guardar(request, response);
        } else if ("actualizar".equals(accion)) {
            actualizar(request, response);
        }
    }

    private void listarProductos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Producto> productos = productoDAO.listarProductos();

        // DEBUG: Verificar en consola
        System.out.println("Cantidad de productos: " + productos.size());
        for (Producto p : productos) {
            System.out.println("Producto: " + p.getNombre() + " - Tipo: " + p.getTipo());
        }

        request.setAttribute("productos", productos);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response, Producto producto)
            throws ServletException, IOException {

        request.setAttribute("producto", producto);
        request.getRequestDispatcher("/formulario.jsp").forward(request, response);
    }

    private void mostrarEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        Producto producto = productoDAO.obtenerProducto(id);
        mostrarFormulario(request, response, producto);
    }

    private void guardar(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String nombre = request.getParameter("nombre");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int idTipo = Integer.parseInt(request.getParameter("idTipo"));

        Producto producto = new Producto(0, nombre, precio, stock, idTipo);
        productoDAO.guardarProducto(producto);

        response.sendRedirect("ProductoServlet");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int idTipo = Integer.parseInt(request.getParameter("idTipo"));

        Producto producto = new Producto(id, nombre, precio, stock, idTipo);
        productoDAO.actualizarProducto(producto);

        response.sendRedirect("ProductoServlet");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        productoDAO.eliminarProducto(id);

        response.sendRedirect("ProductoServlet");
    }
}
