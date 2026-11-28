<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <#include "cabecalho.ftlh">
    <title>Entrar</title>
</head>
<body>
    <h1>Entrar</h1>
    <#if erro??>
        <p>${erro}</p>
    </#if>
    <form action="/login" method="post">
        <label for="email">E-mail</label>
        <input id="email" name="email" type="email" value="${email!}" required>

        <label for="senha">Senha</label>
        <input id="senha" name="senha" type="password" required>

        <button type="submit">Entrar</button>
    </form>
</body>
</html>
