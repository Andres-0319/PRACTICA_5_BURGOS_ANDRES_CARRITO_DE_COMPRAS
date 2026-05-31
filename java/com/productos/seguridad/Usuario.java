package com.productos.seguridad;

import java.sql.PreparedStatement;

import com.productos.datos.Conexion;

public class Usuario {
	/*CONSTRUCTOR*/
	private String nombre;
	private String cedula;
	private String correo;
	private String clave;
	private int estadoCivil;
	private int perfil;
	public String getNombre() {
		return nombre;
	}
	public void setNombre(String nombre) {
		this.nombre = nombre;
	}
	public String getCorreo() {
		return correo;
	}
	public void setCorreo(String correo) {
		this.correo = correo;
	}
	public String getClave() {
		return clave;
	}
	public void setClave(String clave) {
		this.clave = clave;
	}
	public int getEstadoCivil() {
		return estadoCivil;
	}
	public void setEstadoCivil(int estadoCivil) {
		this.estadoCivil = estadoCivil;
	}
	public int getPerfil() {
		return perfil;
	}
	public void setPerfil(int perfil) {
		this.perfil = perfil;
	}
	public String getCedula() {
		return cedula;
	}
	public void setCedula(String cedula) {
		this.cedula = cedula;
	}
	
	public Usuario(String nombre, String cedula, String correo, String clave, int estadoCivil, int perfil) {
		super();
		this.nombre = nombre;
		this.cedula = cedula;
		this.correo = correo;
		this.clave = clave;
		this.estadoCivil = estadoCivil;
		this.perfil = perfil;
	}
	
	/*insertar cliente*/
	public String insertarCliente() {
		String result="";
		Conexion con=new Conexion();
		PreparedStatement pr=null;
		String sql = "INSERT INTO public.tb_usuario (id_per, id_est, nombre_us, cedula_us, correo_us, clave_us) "
                   + "VALUES(?, ?, ?, ?, ?, ?)";
		try {
			pr=con.getConexion().prepareStatement(sql);
			/*EL "2" REPRESENTA AL CLIENTE*/
			pr.setInt(1, 2);
			pr.setInt(2, this.getEstadoCivil());
			pr.setString(3, this.getNombre());
			pr.setString(4, this.getCedula());
			pr.setString(5, this.getCorreo());
			pr.setString(6, this.getClave());
			
			if(pr.executeUpdate()==1) {
				result="Inserción correcta";
			}else {
				result="Error en inserción";
			}
		}catch (Exception ex) {
			result=ex.getMessage();
		}
		finally {
			try {
				pr.close();
				con.getConexion().close();
			}catch (Exception ex) {
				System.out.print(ex.getMessage());
			}
		}
		return result;
	}
	
	public int login(String correo, String clave) {
		Conexion con = new Conexion();
		java.sql.ResultSet rs = null;
		try {
			String sql="SELECT id_per FROM tb_usuario WHERE correo_us='" + correo + "' AND clave_us='" + clave + "'";
			rs = con.Consulta(sql);
			if(rs.next()) {
				return rs.getInt("id_per");
			}
		}catch (Exception e) {
			System.out.println(e.getMessage());
		}
		return -1;
	}
}