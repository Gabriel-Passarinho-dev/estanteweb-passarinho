<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <#include "cabecalho.ftlh">
    <title>Sugestões</title>
</head>
<body>
    <h1>Sugestões de Livros</h1>

    <form action="/sugestoes" method="get">
        <label for="nomeCliente">Nome do cliente</label>
        <input id="nomeCliente" type="text" name="nomeCliente" value="${(nomeCliente!'')}">
        <label for="livroSugerido">Livro sugerido</label>
        <input id="livroSugerido" type="text" name="livroSugerido" value="${(livroSugerido!'')}">
        <button type="submit">Buscar</button>
    </form>

    <p>Encontradas ${sugestoes?size} sugestão(ões).</p>
    <#if sugestoes?size == 0>
        <#if (nomeCliente!'')?has_content || (livroSugerido!'')?has_content>
            <p>Nenhuma sugestão encontrada para <#if (nomeCliente!'')?has_content>cliente “${(nomeCliente!'')}”</#if><#if (nomeCliente!'')?has_content && (livroSugerido!'')?has_content> e </#if><#if (livroSugerido!'')?has_content>livro “${(livroSugerido!'')}”</#if>.</p>
        <#else>
            <p>Nenhuma sugestão cadastrada.</p>
        </#if>
    <#else>
        <ul>
            <#list sugestoes as sugestao>
                <li>${sugestao.nomeCliente} - ${sugestao.livroSugerido}</li>
            </#list>
        </ul>
    </#if>
</body>
</html>
