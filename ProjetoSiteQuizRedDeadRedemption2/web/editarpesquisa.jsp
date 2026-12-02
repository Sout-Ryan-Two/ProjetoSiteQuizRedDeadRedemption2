<%-- 
    Document   : editarpesquisa
    Created on : 2 de dez. de 2026, 09:03:01
    Author     : alunocmc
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
        <title>[Editar] Quiz - Red Dead Redemption 2</title>
        <link rel="shortcut icon" href="Imagens/red_dead_redemption_PNG60.png" type="image/x-icon">
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <%
            int id = Integer.parseInt(request.getParameter("id"));
            String nome = "", email = "";
            int r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0;

            try {
                Connection conexao = ConectDB.conectar();
                PreparedStatement sql = conexao.prepareStatement("SELECT * FROM cadastro WHERE id = ?");
                sql.setInt(1, id);
                ResultSet rs = sql.executeQuery();

                if (rs.next()) {
                    nome = rs.getString("nome");
                    email = rs.getString("email");
                    r1 = rs.getInt("resp1");
                    r2 = rs.getInt("resp2");
                    r3 = rs.getInt("resp3");
                    r4 = rs.getInt("resp4");
                    r5 = rs.getInt("resp5");
                    r6 = rs.getInt("resp6");
                    r7 = rs.getInt("resp7");
                    r8 = rs.getInt("resp8");
                }
            } catch (Exception e) {
                out.println("Erro ao carregar dados: " + e.getMessage());
            }
        %>
        
        <div class="quiz-container">
            <h1>Editar Registro</h1>
            <form method="POST" action="editpesq.jsp">
                <input type="hidden" name="id" value="<%= id %>">

                <label>Nome:</label>
                <input type="text" name="nome" value="<%= nome %>" required>

                <label>Email:</label>
                <input type="email" name="email" value="<%= email %>" required>

                <div class="grade-respostas">
            <div class="item-resposta">
                <label>1. Protagonista do RDR2:</label>
                <select name="resp1" class="select-rdr">
                    <option value="1" <%= r1 == 1 ? "selected" : "" %>>1 - John Marston</option>
                    <option value="2" <%= r1 == 2 ? "selected" : "" %>>2 - Arthur Morgan</option>
                    <option value="3" <%= r1 == 3 ? "selected" : "" %>>3 - Dutch van der Linde</option>
                    <option value="4" <%= r1 == 4 ? "selected" : "" %>>4 - Micah Bell</option>
                </select>
            </div>

            <div class="item-resposta">
                <label>2. Ano da história principal:</label>
                <select name="resp2" class="select-rdr">
                    <option value="1" <%= r2 == 1 ? "selected" : "" %>>1 - 1899</option>
                    <option value="2" <%= r2 == 2 ? "selected" : "" %>>2 - 1911</option>
                    <option value="3" <%= r2 == 3 ? "selected" : "" %>>3 - 1885</option>
                    <option value="4" <%= r2 == 4 ? "selected" : "" %>>4 - 1907</option>
                </select>
            </div>

            <div class="item-resposta">
                <label>3. Nome da gangue:</label>
                <select name="resp3" class="select-rdr">
                    <option value="1" <%= r3 == 1 ? "selected" : "" %>>1 - Gangue O'Driscoll</option>
                    <option value="2" <%= r3 == 2 ? "selected" : "" %>>2 - Gangue Del Lobo</option>
                    <option value="3" <%= r3 == 3 ? "selected" : "" %>>3 - Gangue Van der Linde</option>
                    <option value="4" <%= r3 == 4 ? "selected" : "" %>>4 - Gangue Murfree</option>
                </select>
            </div>

            <div class="item-resposta">
                <label>4. Cidade do assalto fracassado:</label>
                <select name="resp4" class="select-rdr">
                    <option value="1" <%= r4 == 1 ? "selected" : "" %>>1 - Saint Denis</option>
                    <option value="2" <%= r4 == 2 ? "selected" : "" %>>2 - Valentine</option>
                    <option value="3" <%= r4 == 3 ? "selected" : "" %>>3 - Strawberry</option>
                    <option value="4" <%= r4 == 4 ? "selected" : "" %>>4 - Blackwater</option>
                </select>
            </div>

            <div class="item-resposta">
                <label>5. Líder e fundador da gangue:</label>
                <select name="resp5" class="select-rdr">
                    <option value="1" <%= r5 == 1 ? "selected" : "" %>>1 - Hosea Matthews</option>
                    <option value="2" <%= r5 == 2 ? "selected" : "" %>>2 - Dutch van der Linde</option>
                    <option value="3" <%= r5 == 3 ? "selected" : "" %>>3 - Bill Williamson</option>
                    <option value="4" <%= r5 == 4 ? "selected" : "" %>>4 - Javier Escuella</option>
                </select>
            </div>

            <div class="item-resposta">
                <label>6. Doença de Arthur Morgan:</label>
                <select name="resp6" class="select-rdr">
                    <option value="1" <%= r6 == 1 ? "selected" : "" %>>1 - Cólera</option>
                    <option value="2" <%= r6 == 2 ? "selected" : "" %>>2 - Malária</option>
                    <option value="3" <%= r6 == 3 ? "selected" : "" %>>3 - Tuberculose</option>
                    <option value="4" <%= r6 == 4 ? "selected" : "" %>>4 - Febre Amarela</option>
                </select>
            </div>

            <div class="item-resposta">
                <label>7. Filho de John e Abigail:</label>
                <select name="resp7" class="select-rdr">
                    <option value="1" <%= r7 == 1 ? "selected" : "" %>>1 - Jack Marston</option>
                    <option value="2" <%= r7 == 2 ? "selected" : "" %>>2 - Lenny Summers</option>
                    <option value="3" <%= r7 == 3 ? "selected" : "" %>>3 - Kieran Duffy</option>
                    <option value="4" <%= r7 == 4 ? "selected" : "" %>>4 - Sean MacGuire</option>
                </select>
            </div>

            <div class="item-resposta">
                <label>8. Agência de detetives:</label>
                <select name="resp8" class="select-rdr">
                    <option value="1" <%= r8 == 1 ? "selected" : "" %>>1 - FBI</option>
                    <option value="2" <%= r8 == 2 ? "selected" : "" %>>2 - Pinkerton</option>
                    <option value="3" <%= r8 == 3 ? "selected" : "" %>>3 - Marshals</option>
                    <option value="4" <%= r8 == 4 ? "selected" : "" %>>4 - O'Driscolls</option>
                </select>
            </div>

                <div class="acoes-quiz">
                    <input class="bt" type="submit" value="Salvar Alterações">
                    <a class="bt btn-voltar-quiz" href="listar.jsp">Cancelar</a>
                </div>
            </form>
        </div>
    </body>