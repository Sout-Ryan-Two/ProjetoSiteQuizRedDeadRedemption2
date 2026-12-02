/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;
import model.PesqBean;
import util.ConectDB;
import java.sql.*;
import javax.swing.JOptionPane;

/**
 *
 * @author souto
 */
public class InserirDAO {
    Statement executar;
    PreparedStatement sql;
    Connection conexao;
    ResultSet listar;
    
     public boolean Inserir(PesqBean p) throws ClassNotFoundException, SQLException{
      try{
        conexao=ConectDB.conectar();
        sql=conexao.prepareStatement("Insert into cadastro (nome,email,resp1,resp2,resp3,resp4,resp5,resp6,resp7,resp8) values (?,?,?,?,?,?,?,?,?,?)");
        sql.setString(1, p.getNome());
        sql.setString(2, p.getEmail());
        sql.setInt(3,p.getResp1());
        sql.setInt(4,p.getResp2());
        sql.setInt(5,p.getResp3());
        sql.setInt(6,p.getResp4());
        sql.setInt(7,p.getResp5());
        sql.setInt(8,p.getResp6());
        sql.setInt(9,p.getResp7());
        sql.setInt(10,p.getResp8());
        sql.executeUpdate();
        return true;
      }
      catch (SQLException e){
          System.out.println("Erro: "+e);
          return false;
      }
    }
    
}
