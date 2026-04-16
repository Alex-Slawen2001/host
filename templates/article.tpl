{extends file="layouts/main.tpl"}

{block name="content"}

    <div class="container">

        <h1>{$article.title}</h1>

        <img src="data:image/svg+xml,
<svg xmlns='http://www.w3.org/2000/svg' width='400' height='200'>
<rect width='100%' height='100%' fill='#ddd'/>
</svg>">

        <p>{$article.content}</p>

        <h3 style="margin-top:30px;">Похожие статьи</h3>

        <div class="row">
            {foreach $related as $r}
                <div class="card">
                    <img src="data:image/svg+xml,
<svg xmlns='http://www.w3.org/2000/svg' width='400' height='200'>
<rect width='100%' height='100%' fill='#ddd'/>
</svg>">
                    <div class="card-content">
                        <h4>{$r.title}</h4>
                        <a href="/article/{$r.id}">Читать</a>
                    </div>
                </div>
            {/foreach}
        </div>

    </div>

{/block}