<%-- 
    Document   : listar
    Created on : 28 de nov. de 2026, 22:11:24
    Author     : souto
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>[Listar]Quiz - Red Dead Redemption 2</title>
        
        <link rel="shortcut icon" href="Imagens/red_dead_redemption_PNG60.png" type="image/x-icon">
        
        <link rel="stylesheet" href="CSS/styleJSP.css">d
    </head>
    <body>
        <div>
            <h1></h1>
            <table>
                <thead>
                    <tr>
                        <th>Nome</th>
                        <th>E-Mail</th>
                        <th>R1</th>
                        <th>R2</th>
                        <th>R3</th>
                        <th>R4</th>
                        <th>R5</th>
                        <th>R6</th>
                        <th>R7</th>
                        <th>R8</th>
                    </tr>
                </thead>
                  
                <tbody>
                    <%
                     try{  
                       PreparedStatement sql;
                       ResultSet lista;
                       Connection conexao;
                       conexao=ConectaBD.conectar();
                       sql=conexao.prepareStatement("select * from pesquisa");
                       lista=sql.executeQuery();
                       
                       while (lista.next()){
                       
                          String nome=lista.getString("nome");
                          String email=lista.getString("email");
                          int resp1=lista.getInt("R1");
                          int resp2=lista.getInt("R2");
                          int resp3=lista.getInt("R3");
                          int resp4=lista.getInt("R4");
                       
                       %>
                       <tr>
                           <td><%= nome %></td>
                           <td><%= email %></td>
                           <td><%= resp1 %></td>
                           <td><%= resp2 %></td>
                           <td><%= resp3 %></td>
                           <td><%= resp4 %></td>
                           <td> <a href="editarpesquisa.jsp?nome=<%= nome %>" class="w3-button w3-blue w3-small w3-round">Editar</a></td>
                           <td> <a href="excluirpesquisa.jsp?nome=<%= nome %>" class="w3-button w3-red w3-small w3-round">Excluir</a></td>
                       </tr>
                       <% 
                           }
                           } catch (Exception e){
                               out.println("<tr><td colspan='6'>Erro: "+ e.getMessage()+ "</td></tr>");
                           }

                       %>
                </tbody>              
            </table>
        </div>
    </body>
</html>
