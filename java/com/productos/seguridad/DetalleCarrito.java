package com.productos.seguridad;

public class DetalleCarrito {
	private Producto producto;
    private int cantidad;
    
	public Producto getProducto() {
		return producto;
	}
	public void setProducto(Producto producto) {
		this.producto = producto;
	}
	public int getCantidad() {
		return cantidad;
	}
	public void setCantidad(int cantidad) {
		this.cantidad = cantidad;
	}
	public DetalleCarrito(Producto producto, int cantidad) {
		super();
		this.producto = producto;
		this.cantidad = cantidad;
	}
	public double getSubtotal() { 
        return this.producto.getPrecio() * this.cantidad; 
    }
}