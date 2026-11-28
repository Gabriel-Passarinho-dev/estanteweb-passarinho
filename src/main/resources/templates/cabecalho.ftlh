<header>
    <h2>EstanteWeb</h2>
    <a href="/">Voltar para o início</a>
    <#if usuarioLogado??>
        <span>Olá, ${usuarioLogado.nome}!</span>
        <form action="/logout" method="post" style="display: inline;">
            <button type="submit">Sair</button>
        </form>
    <#else>
        <a href="/login">Entrar</a>
    </#if>
</header>

<hr>