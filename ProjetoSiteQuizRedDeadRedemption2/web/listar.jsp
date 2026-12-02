<%-- 
    Document   : listar
    Created on : 28 de nov. de 2026, 22:11:24
    Author     : souto
--%>
<%@page import="util.ConectDB"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>[Listar]Quiz - Red Dead Redemption 2</title>
        
        <link rel="shortcut icon" href="Imagens/red_dead_redemption_PNG60.png" type="image/x-icon">
        
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <header>
            <img class="RDR2" src="Imagens/name-RDR2.png" alt="Logo Red Dead Redemption 2">
        </header>
        <div class="listar-container">
            <h1>Registros do Quiz - Red Dead Redemption 2</h1>           
            <div class="tabela-wrapper">
                <table class="tabela-rdr">
                    <thead>
                        <tr>
                            <th>Nome</th>
                            <th>E-Mail</th>
                            <th>Resp. 1</th>
                            <th>Resp. 2</th>
                            <th>Resp. 3</th>
                            <th>Resp. 4</th>
                            <th>Resp. 5</th>
                            <th>Resp. 6</th>
                            <th>Resp. 7</th>
                            <th>Resp. 8</th>
                            <th>Ações</th>
                        </tr>
                    </thead>                     
                    <tbody>
                        <%
                         try{  
                           PreparedStatement sql;
                           ResultSet lista;
                           Connection conexao;
                           conexao=ConectDB.conectar();
                           sql=conexao.prepareStatement("select * from cadastro");
                           lista=sql.executeQuery();
                           
                           while (lista.next()){
                              int id = lista.getInt("id");
                              String nome=lista.getString("nome");
                              String email=lista.getString("email");
                              int resp1=lista.getInt("resp1");
                              int resp2=lista.getInt("resp2");
                              int resp3=lista.getInt("resp3");
                              int resp4=lista.getInt("resp4");
                              int resp5=lista.getInt("resp5");
                              int resp6=lista.getInt("resp6");
                              int resp7=lista.getInt("resp7");
                              int resp8=lista.getInt("resp8");
                           
                           %>
                           <tr>
                               <td><%= nome %></td>
                               <td><%= email %></td>
                               <td><%= resp1 %></td>
                               <td><%= resp2 %></td>
                               <td><%= resp3 %></td>
                               <td><%= resp4 %></td>
                               <td><%= resp5 %></td>
                               <td><%= resp6 %></td>
                               <td><%= resp7 %></td>
                               <td><%= resp8 %></td>
                               <td class="celula-acoes">
                                    <a href="editarpesquisa.jsp?id=<%= id %>" class="btn-acao btn-editar">Editar</a>
                                    <a href="excluir.jsp?id=<%= id %>" class="btn-acao btn-excluir" onclick="return confirm('Tem a certeza que deseja excluir o registo de <%= nome %>?');">Excluir</a>
                               </td>
                           </tr>    
                           <% 
                               }
                               } catch (Exception e){
                                   out.println("<tr><td colspan='11'>Erro: "+ e.getMessage()+ "</td></tr>");
                               }
                           %>
                    </tbody>              
                </table>
            </div>

            <div class="acoes">
                <a class="bt" href="quiz.html">Novo Quiz</a>
                <a class="bt btn-voltar-quiz" href="menu.html">Voltar ao Menu</a>
            </div>
        </div>
    </body>
</html>
