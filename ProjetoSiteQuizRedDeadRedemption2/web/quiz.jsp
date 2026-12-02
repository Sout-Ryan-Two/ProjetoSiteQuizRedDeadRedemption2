<%-- 
    Document   : quiz.jsp
    Created on : 28 de nov. de 2026, 22:01:15
    Author     : souto
--%>
<%@page import="DAO.InserirDAO"%>
<%@page import="javax.swing.JOptionPane"%>
<%@page import="model.PesqBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>[QuizJSP]Quiz - Red Dead Redemption 2</title>        
        <link rel="shortcut icon" href="Imagens/red_dead_redemption_PNG60.png" type="image/x-icon">        
        <link rel="stylesheet" href="CSS/style.css"> 
    </head>
    <body>
        <header>
            <img class="RDR2" src="Imagens/name-RDR2.png" alt="Logo Red Dead Redemption 2">
        </header>
        <%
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

           PesqBean pesq = new PesqBean();

           // Definir resposta das questões
           int pontos = 0;
           if (resp1 == 2) pontos++;
           if (resp2 == 1) pontos++;
           if (resp3 == 3) pontos++;
           if (resp4 == 4) pontos++;
           if (resp5 == 2) pontos++;
           if (resp6 == 3) pontos++;
           if (resp7 == 1) pontos++;
           if (resp8 == 2) pontos++;

           pesq.setNome(nome);
           pesq.setEmail(email);
           pesq.setResp1(resp1);
           pesq.setResp2(resp2);
           pesq.setResp3(resp3);
           pesq.setResp4(resp4); 
           pesq.setResp5(resp5);
           pesq.setResp6(resp6);
           pesq.setResp7(resp7);
           pesq.setResp8(resp8);

           InserirDAO pesquisa = new InserirDAO();
           boolean salvou = pesquisa.Inserir(pesq);
        %>

        <div class="tela-centralizada">
            <div class="resultado-box">
                <% if (salvou) { %>
                    <h1>Quiz Concluído!</h1>
                    <p class="mensagem-resultado">
                        Parabéns, <strong><%= nome %></strong>! Suas respostas foram salvas com sucesso.
                    </p>
                    <div class="placar-box">
                        <span>Sua Pontuação:</span>
                        <strong><%= pontos %> / 8</strong>
                    </div>
                    <div class="acoes">
                        <a class="bt" href="listar.jsp">Ver Resultados</a>
                        <a class="bt btn-voltar-quiz" href="menu.html">Voltar ao Menu</a>
                    </div>
                <% } else { %>
                    <h1>Erro no Cadastro</h1>
                    <p class="mensagem-resultado">
                        Não foi possível salvar suas respostas no banco de dados.
                    </p>
                    <div class="acoes">
                        <a class="bt" href="quiz.html">Tentar Novamente</a>
                    </div>
                <% } %>
            </div>
        </div>
    </body>
</html>
