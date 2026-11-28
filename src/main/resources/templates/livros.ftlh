<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <#include "cabecalho.ftlh">
    <title>Acervo de Livros</title>
</head>
<body>
    <h1>Acervo de Livros</h1>

    <#if usuarioLogado??>
        <p><a href="/livros/novo">Novo livro</a></p>
    </#if>

    <form action="/livros/html" method="get">
        <label for="q">Título</label>
        <input id="q" type="text" name="q" value="${(q!'')}">
        <label for="autor">Autor</label>
        <input id="autor" type="text" name="autor" value="${(autor!'')}">
        <button type="submit">Buscar</button>
    </form>

    <p>Encontrados ${livros?size} livro(s).</p>
    <#if livros?size == 0>
        <#if (q!'')?has_content || (autor!'')?has_content>
            <p>Nenhum livro encontrado para <#if (q!'')?has_content>o título “${(q!'')}”</#if><#if (q!'')?has_content && (autor!'')?has_content> e </#if><#if (autor!'')?has_content>o autor “${(autor!'')}”</#if>.</p>
        <#else>
            <p>Nenhum livro no acervo no momento.</p>
        </#if>
    <#else>
        <ul>
            <#list livros as livro>
                <li><a href="/livros/${livro.id?c}">${livro.titulo}</a></li>
            </#list>
        </ul>
    </#if>
</body>
</html>
