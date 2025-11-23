package com.tienda.test;

import com.tienda.util.DatabaseConnection;
import java.sql.Connection;

/**
 * Clase de prueba para verificar la conexión a la base de datos
 */
public class TestConnection {
    
    public static void main(String[] args) {
        System.out.println("🔧 Probando conexión a la base de datos...");
        
        try {
            DatabaseConnection dbConn = DatabaseConnection.getInstance();
            Connection conn = dbConn.getConnection();
            
            if (conn != null && !conn.isClosed()) {
                System.out.println("✅ Conexión exitosa a MySQL!");
                System.out.println("   URL: " + conn.getMetaData().getURL());
                System.out.println("   Usuario: " + conn.getMetaData().getUserName());
                System.out.println("   Driver: " + conn.getMetaData().getDriverName());
                System.out.println("   Versión: " + conn.getMetaData().getDatabaseProductVersion());
            } else {
                System.out.println("❌ Error: No se pudo establecer conexión");
            }
            
        } catch (Exception e) {
            System.out.println("❌ Error al conectar: " + e.getMessage());
            e.printStackTrace();
        }
    }
}