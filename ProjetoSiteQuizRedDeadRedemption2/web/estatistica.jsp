<%-- 
    Document   : estatistica
    Created on : 2 de dez. de 2026, 17:07:57
    Author     : souto
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="util.ConectDB"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>[Estatísticas] Quiz - Red Dead Redemption 2</title>
        <link rel="shortcut icon" href="Imagens/red_dead_redemption_PNG60.png" type="image/x-icon">
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <%
            // Matriz [8 perguntas][4 alternativas] para contar os votos
            int[][] contagem = new int[8][4];
            int totalParticipantes = 0;

            String[] perguntas = {
                "1. Quem é o protagonista principal de Red Dead Redemption 2?",
                "2. Em que ano se passa a história principal de Red Dead Redemption 2?",
                "3. Qual é o nome da gangue da qual Arthur Morgan faz parte?",
                "4. Qual cidade foi palco do assalto fracassado antes do início do jogo?",
                "5. Quem é o líder e fundador da gangue?",
                "6. Qual doença Arthur Morgan contrai ao longo da história?",
                "7. Qual é o nome do filho de John Marston e Abigail Roberts?",
                "8. Qual é o nome da agência de detetives que persegue a gangue?"
            };

            String[][] opcoes = {
                {"John Marston", "Arthur Morgan", "Dutch van der Linde", "Micah Bell"},
                {"1899", "1911", "1885", "1907"},
                {"Gangue O'Driscoll", "Gangue Del Lobo", "Gangue Van der Linde", "Gangue Murfree"},
                {"Saint Denis", "Valentine", "Strawberry", "Blackwater"},
                {"Hosea Matthews", "Dutch van der Linde", "Bill Williamson", "Javier Escuella"},
                {"Cólera", "Malária", "Tuberculose", "Febre Amarela"},
                {"Jack Marston", "Lenny Summers", "Kieran Duffy", "Sean MacGuire"},
                {"FBI", "Pinkerton", "Marshals", "O'Driscolls"}
            };

            // Gabarito (índice 0 a 3) para destacar a resposta certa na tabela
            int[] gabarito = {1, 0, 2, 3, 1, 2, 0, 1};

            try {
                Connection conexao = ConectDB.conectar();
                PreparedStatement sql = conexao.prepareStatement("SELECT resp1, resp2, resp3, resp4, resp5, resp6, resp7, resp8 FROM cadastro");
                ResultSet rs = sql.executeQuery();

                while (rs.next()) {
                    totalParticipantes++;
                    for (int q = 0; q < 8; q++) {
                        int resposta = rs.getInt("resp" + (q + 1));
                        if (resposta >= 1 && resposta <= 4) {
                            contagem[q][resposta - 1]++;
                        }
                    }
                }
            } catch (Exception e) {
                out.println("<p style='color:white; text-align:center;'>Erro ao calcular estatísticas: " + e.getMessage() + "</p>");
            }
        %>

        <div class="listar-container">
            <h1>Estatísticas do Quiz</h1>
            <p class="subtitulo-estatistica">
                Total de participantes registrados: <strong><%= totalParticipantes %></strong>
            </p>

            <div class="tabela-wrapper">
                <table class="tabela-rdr tabela-estatistica">
                    <thead>
                        <tr>
                            <th>Questão</th>
                            <th>Opção 1</th>
                            <th>Opção 2</th>
                            <th>Opção 3</th>
                            <th>Opção 4</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (int q = 0; q < 8; q++) {
                        %>
                        <tr>
                            <td class="coluna-pergunta"><%= perguntas[q] %></td>
                            <%
                                for (int alt = 0; alt < 4; alt++) {
                                    double porcentagem = (totalParticipantes > 0) 
                                        ? (contagem[q][alt] * 100.0) / totalParticipantes 
                                        : 0.0;
                                    String classeCerta = (alt == gabarito[q]) ? "resposta-correta" : "";
                            %>
                            <td class="<%= classeCerta %>">
                                <span class="texto-opcao"><%= opcoes[q][alt] %></span>
                                <strong class="valor-porcentagem"><%= String.format("%.1f", porcentagem) %>%</strong>
                                <small class="qtd-votos">(<%= contagem[q][alt] %> votos)</small>
                            </td>
                            <%
                                }
                            %>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>

            <div class="acoes-quiz">
                <a class="bt" href="listar.jsp">Ver Lista Completa</a>
                <a class="bt btn-voltar-quiz" href="menu.html">Voltar ao Menu</a>
            </div>
        </div>
    </body>
</html>
