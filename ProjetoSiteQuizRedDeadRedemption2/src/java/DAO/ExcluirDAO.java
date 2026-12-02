/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import util.ConectDB;

/**
 *
 * @author souto
 */
public class ExcluirDAO {
    Connection conexao;
    PreparedStatement sql;

    public boolean Excluir(int id) throws ClassNotFoundException {
        try {
            conexao = ConectDB.conectar();
            sql = conexao.prepareStatement("DELETE FROM cadastro WHERE id = ?");
            sql.setInt(1, id);
            
            return sql.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Erro ao excluir: " + e.getMessage());
            return false;
        }
    }
}
