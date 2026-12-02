<%-- 
    Document   : excluir.jsp
    Created on : 2 de dez. de 2026, 09:04:30
    Author     : alunocmc
--%>

<%@page import="DAO.ExcluirDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>[Excluir] Quiz - Red Dead Redemption 2</title>
        <link rel="shortcut icon" href="Imagens/red_dead_redemption_PNG60.png" type="image/x-icon">
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <%
            int id = Integer.parseInt(request.getParameter("id"));
            ExcluirDAO dao = new ExcluirDAO();
            boolean excluido = dao.Excluir(id);
        %>

        <div class="tela-centralizada">
            <div class="resultado-box">
                <% if (excluido) { %>
                    <h1>Registo Excluído!</h1>
                    <p class="mensagem-resultado">
                        O participante foi removido da base de dados com sucesso.
                    </p>
                <% } else { %>
                    <h1>Erro ao Excluir</h1>
                    <p class="mensagem-resultado">
                        Não foi possível encontrar ou remover este registo.
                    </p>
                <% } %>
                <div class="acoes-quiz">
                    <a class="bt" href="listar.jsp">Voltar para Lista</a>
                </div>
            </div>
        </div>
    </body>
</html>
