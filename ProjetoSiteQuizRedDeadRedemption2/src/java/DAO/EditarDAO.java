/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.swing.JOptionPane;
import util.ConectDB;

/**
 *
 * @author souto
 */
public class EditarDAO {    
    
    public EditarDAO(){       
    }  
    
    Connection conexao;
    PreparedStatement sql;
    
    public void Editar(int id, String nome,String email, int resp1, int resp2, int resp3, int resp4, int resp5, int resp6, int resp7,int resp8){
        
        try{
            conexao=ConectDB.conectar();
            sql=conexao.prepareStatement("update pesquisa set nome=?,email=?,resp1=?,resp12=?,resp13=?,resp14=? where id=?");
            sql.setString(1, nome);
            sql.setString(2, email);
            sql.setInt(3, resp1);
            sql.setInt(4, resp2);
            sql.setInt(5, resp3);
            sql.setInt(6, resp4);
            sql.setInt(7, resp5);
            sql.setInt(8, resp6);
            sql.setInt(9, resp7);
            sql.setInt(10, resp8);                       
            sql.setInt(11, id);
            int verifica=sql.executeUpdate();
            if (verifica>0){
                JOptionPane.showMessageDialog(null,"Alteração Efetuada !!!");
            }
            else{
               JOptionPane.showMessageDialog(null,"Registro não encontrado !!!"); 
            }
            
        }
        catch(Exception e){
            JOptionPane.showMessageDialog(null,"erro: "+e);
        }
    }
    
    
}
