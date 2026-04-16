{extends file="layouts/main.tpl"}

{block name="content"}

    <div class="container">

        <h1>{$category.name}</h1>
        <p>{$category.description}</p>

        <div style="margin: 15px 0;">
            <a href="?sort=date">По дате</a> |
            <a href="?sort=views">По просмотрам</a>
        </div>

        <div class="row">
            {foreach $articles as $a}
                <div class="card">
                    <img src="data:image/svg+xml,
<svg xmlns='http://www.w3.org/2000/svg' width='400' height='200'>
<rect width='100%' height='100%' fill='#ddd'/>
</svg>">
                    <div class="card-content">
                        <h3>{$a.title}</h3>
                        <p>{$a.description}</p>
                        <a href="/article/{$a.id}">Читать</a>
                    </div>
                </div>
            {/foreach}
        </div>

        {if $pages > 1}
            <div style="margin-top:20px;">
                {for $i=1 to $pages}
                    <a href="?page={$i}&sort={$sort}">{$i}</a>
                {/for}
            </div>
        {/if}

    </div>

{/block}