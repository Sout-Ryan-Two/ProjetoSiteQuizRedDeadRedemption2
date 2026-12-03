<%-- 
    Document   : editpesq
    Created on : 2 de dez. de 2026, 09:04:10
    Author     : alunocmc
--%>

<%@page import="DAO.EditarDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>[Editado] Quiz - Red Dead Redemption 2</title>
        <link rel="shortcut icon" href="Imagens/red_dead_redemption_PNG60.png" type="image/x-icon">
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <%
            int id = Integer.parseInt(request.getParameter("id"));
            String nome = request.getParameter("nome");
            String email = request.getParameter("email");
            int resp1 = Integer.parseInt(request.getParameter("resp1"));
            int resp2 = Integer.parseInt(request.getParameter("resp2"));
            int resp3 = Integer.parseInt(request.getParameter("resp3"));
            int resp4 = Integer.parseInt(request.getParameter("resp4"));
            int resp5 = Integer.parseInt(request.getParameter("resp5"));
            int resp6 = Integer.parseInt(request.getParameter("resp6"));
            int resp7 = Integer.parseInt(request.getParameter("resp7"));
            int resp8 = Integer.parseInt(request.getParameter("resp8"));

            EditarDAO dao = new EditarDAO();
            boolean atualizado = dao.Editar(id, nome, email, resp1, resp2, resp3, resp4, resp5, resp6, resp7, resp8);
        %>

        <div class="tela-centralizada">
            <div class="resultado-box">
                <% if (atualizado) { %>d
                    <h1>Alteração Efetuada!</h1>
                    <p class="mensagem-resultado">
                        Os dados de <strong><%= nome %></strong> foram atualizados com sucesso.
                    </p>
                <% } else { %>
                    <h1>Erro ao Atualizar</h1>
                    <p class="mensagem-resultado">
                        Não foi possível encontrar ou atualizar o registro.
                    </p>
                <% } %>
                <div class="acoes-quiz">
                    <a class="bt" href="listar.jsp">Voltar para Lista</a>
                </div>
            </div>
        </div>
    </body>
</html>
