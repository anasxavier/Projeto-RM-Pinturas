<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*" %>
<%
    // Define como true enquanto estiver testando; em produção, deixe false.
    final boolean DEBUG = true;

    // Necessário para acentos (ex.: "João") chegarem corretos no banco
    request.setCharacterEncoding("UTF-8");

    String vnome     = request.getParameter("txtnome");
    String vtelefone = request.getParameter("txttelefone");
    String vemail    = request.getParameter("txtemail");

    if (vnome == null || vnome.trim().isEmpty()
            || vtelefone == null || vtelefone.trim().isEmpty()
            || vemail == null || vemail.trim().isEmpty()) {
        response.setStatus(400);
        out.print("{\"ok\":false,\"erro\":\"Dados incompletos.\"}");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/rm_pinturas"
               + "?useUnicode=true&characterEncoding=UTF-8"
               + "&useSSL=false&allowPublicKeyRetrieval=true"
               + "&serverTimezone=America/Sao_Paulo";
    String usuario = "root";
    String senha   = "";

    // IP do visitante (para o seu controle de acessos)
    String ip = request.getHeader("X-Forwarded-For");
    if (ip == null || ip.isEmpty()) ip = request.getRemoteAddr();
    if (ip != null && ip.length() > 45) ip = ip.substring(0, 45);

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection conexao = DriverManager.getConnection(url, usuario, senha);
             PreparedStatement stm = conexao.prepareStatement(
                 "INSERT INTO clientes (nome, telefone, email, ip_acesso) VALUES (?,?,?,?)")) {
            stm.setString(1, vnome.trim());
            stm.setString(2, vtelefone.trim());
            stm.setString(3, vemail.trim());
            stm.setString(4, ip);
            stm.executeUpdate();
        }
        out.print("{\"ok\":true}");
    } catch (Exception e) {
        e.printStackTrace();   // aparece em xampp\tomcat\logs\catalina.out / stderr
        response.setStatus(500);
        String detalhe = DEBUG ? String.valueOf(e) : "Erro ao salvar.";
        detalhe = detalhe.replace("\\", "/").replace("\"", "'").replaceAll("[\\r\\n]+", " ");
        out.print("{\"ok\":false,\"erro\":\"" + detalhe + "\"}");
    }
%>
