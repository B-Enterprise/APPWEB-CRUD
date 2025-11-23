package com.tienda.servlet;

import com.tienda.dao.ProductoDAO;
import com.tienda.model.Producto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * Servlet controlador para manejar todas las operaciones CRUD de productos
 * Utiliza el patrón MVC para separar la lógica de negocio de la presentación
 */
@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private ProductoDAO productoDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        productoDAO = new ProductoDAO();
    }
    
    /**
     * Maneja las peticiones GET (mostrar, listar, buscar)
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "listar";
        }
        
        switch (action) {
            case "listar":
                listarProductos(request, response);
                break;
            case "nuevo":
                mostrarFormularioNuevo(request, response);
                break;
            case "editar":
                mostrarFormularioEditar(request, response);
                break;
            case "eliminar":
                eliminarProducto(request, response);
                break;
            case "buscar":
                buscarProductos(request, response);
                break;
            case "ver":
                verProducto(request, response);
                break;
            default:
                listarProductos(request, response);
                break;
        }
    }
    
    /**
     * Maneja las peticiones POST (crear, actualizar)
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "crear";
        }
        
        switch (action) {
            case "crear":
                crearProducto(request, response);
                break;
            case "actualizar":
                actualizarProducto(request, response);
                break;
            case "buscar":
                buscarProductos(request, response);
                break;
            default:
                listarProductos(request, response);
                break;
        }
    }
    
    /**
     * Lista todos los productos
     */
    private void listarProductos(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            List<Producto> productos = productoDAO.obtenerTodos();
            List<String> categorias = productoDAO.obtenerCategorias();
            
            request.setAttribute("productos", productos);
            request.setAttribute("categorias", categorias);
            request.setAttribute("totalProductos", productos.size());
            
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar los productos: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Muestra el formulario para crear un nuevo producto
     */
    private void mostrarFormularioNuevo(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            List<String> categorias = productoDAO.obtenerCategorias();
            request.setAttribute("categorias", categorias);
            request.getRequestDispatcher("/crear.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar el formulario: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Muestra el formulario para editar un producto existente
     */
    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Producto producto = productoDAO.obtenerPorId(id);
            List<String> categorias = productoDAO.obtenerCategorias();
            
            if (producto != null) {
                request.setAttribute("producto", producto);
                request.setAttribute("categorias", categorias);
                request.getRequestDispatcher("/editar.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Producto no encontrado");
                listarProductos(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID de producto inválido");
            listarProductos(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar el producto: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Ver detalles de un producto
     */
    private void verProducto(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Producto producto = productoDAO.obtenerPorId(id);
            
            if (producto != null) {
                request.setAttribute("producto", producto);
                request.getRequestDispatcher("/ver.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Producto no encontrado");
                listarProductos(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID de producto inválido");
            listarProductos(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al cargar el producto: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Crea un nuevo producto
     */
    private void crearProducto(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // Obtener parámetros del formulario
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            BigDecimal precio = new BigDecimal(request.getParameter("precio"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            String categoria = request.getParameter("categoria");
            String nuevaCategoria = request.getParameter("nuevaCategoria");
            
            // Si se especifica una nueva categoría, usarla
            if (nuevaCategoria != null && !nuevaCategoria.trim().isEmpty()) {
                categoria = nuevaCategoria.trim();
            }
            
            // Validar datos
            if (nombre == null || nombre.trim().isEmpty()) {
                request.setAttribute("error", "El nombre es obligatorio");
                mostrarFormularioNuevo(request, response);
                return;
            }
            
            if (precio.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "El precio debe ser mayor que cero");
                mostrarFormularioNuevo(request, response);
                return;
            }
            
            if (stock < 0) {
                request.setAttribute("error", "El stock no puede ser negativo");
                mostrarFormularioNuevo(request, response);
                return;
            }
            
            // Crear producto
            Producto producto = new Producto(nombre.trim(), descripcion, precio, stock, categoria);
            
            if (productoDAO.crear(producto)) {
                request.setAttribute("mensaje", "Producto creado exitosamente");
            } else {
                request.setAttribute("error", "Error al crear el producto");
            }
            
            listarProductos(request, response);
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Datos numéricos inválidos");
            mostrarFormularioNuevo(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al crear el producto: " + e.getMessage());
            mostrarFormularioNuevo(request, response);
        }
    }
    
    /**
     * Actualiza un producto existente
     */
    private void actualizarProducto(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // Obtener parámetros del formulario
            int id = Integer.parseInt(request.getParameter("id"));
            String nombre = request.getParameter("nombre");
            String descripcion = request.getParameter("descripcion");
            BigDecimal precio = new BigDecimal(request.getParameter("precio"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            String categoria = request.getParameter("categoria");
            String nuevaCategoria = request.getParameter("nuevaCategoria");
            
            // Si se especifica una nueva categoría, usarla
            if (nuevaCategoria != null && !nuevaCategoria.trim().isEmpty()) {
                categoria = nuevaCategoria.trim();
            }
            
            // Validar datos
            if (nombre == null || nombre.trim().isEmpty()) {
                request.setAttribute("error", "El nombre es obligatorio");
                mostrarFormularioEditar(request, response);
                return;
            }
            
            if (precio.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "El precio debe ser mayor que cero");
                mostrarFormularioEditar(request, response);
                return;
            }
            
            if (stock < 0) {
                request.setAttribute("error", "El stock no puede ser negativo");
                mostrarFormularioEditar(request, response);
                return;
            }
            
            // Crear producto con datos actualizados
            Producto producto = new Producto();
            producto.setId(id);
            producto.setNombre(nombre.trim());
            producto.setDescripcion(descripcion);
            producto.setPrecio(precio);
            producto.setStock(stock);
            producto.setCategoria(categoria);
            
            if (productoDAO.actualizar(producto)) {
                request.setAttribute("mensaje", "Producto actualizado exitosamente");
            } else {
                request.setAttribute("error", "Error al actualizar el producto");
            }
            
            listarProductos(request, response);
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Datos numéricos inválidos");
            mostrarFormularioEditar(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al actualizar el producto: " + e.getMessage());
            mostrarFormularioEditar(request, response);
        }
    }
    
    /**
     * Elimina un producto
     */
    private void eliminarProducto(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            
            if (productoDAO.eliminar(id)) {
                request.setAttribute("mensaje", "Producto eliminado exitosamente");
            } else {
                request.setAttribute("error", "Error al eliminar el producto");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID de producto inválido");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al eliminar el producto: " + e.getMessage());
        }
        
        listarProductos(request, response);
    }
    
    /**
     * Busca productos por nombre o categoría
     */
    private void buscarProductos(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            String tipoBusqueda = request.getParameter("tipoBusqueda");
            String termino = request.getParameter("termino");
            List<Producto> productos;
            
            if (termino == null || termino.trim().isEmpty()) {
                productos = productoDAO.obtenerTodos();
                request.setAttribute("mensaje", "Mostrando todos los productos");
            } else {
                if ("categoria".equals(tipoBusqueda)) {
                    productos = productoDAO.buscarPorCategoria(termino.trim());
                } else {
                    productos = productoDAO.buscarPorNombre(termino.trim());
                }
                
                request.setAttribute("mensaje", "Resultados para: " + termino);
                request.setAttribute("terminoBusqueda", termino);
                request.setAttribute("tipoBusqueda", tipoBusqueda);
            }
            
            List<String> categorias = productoDAO.obtenerCategorias();
            
            request.setAttribute("productos", productos);
            request.setAttribute("categorias", categorias);
            request.setAttribute("totalProductos", productos.size());
            
            request.getRequestDispatcher("/buscar.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al buscar productos: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}