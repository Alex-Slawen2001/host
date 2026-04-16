{extends file="layouts/main.tpl"}

{block name="content"}

    <div class="container">

        {foreach $categories as $cat}
            {if $cat.articles|@count}

                <div class="category-block">

                    <div class="category-header">
                        <h2>{$cat.name}</h2>
                        <a href="/category/{$cat.id}">View All</a>
                    </div>

                    <div class="row">
                        {foreach $cat.articles as $a}
                            <div class="card">

                                <img src="data:image/svg+xml,
<svg xmlns='http://www.w3.org/2000/svg' width='400' height='200'>
<rect width='100%' height='100%' fill='#ddd'/>
</svg>">

                                <div class="card-content">
                                    <h3>{$a.title}</h3>
                                    <p>{$a.description}</p>
                                    <a href="/article/{$a.id}">Continue Reading</a>
                                </div>

                            </div>
                        {/foreach}
                    </div>

                </div>

            {/if}
        {/foreach}

    </div>

{/block}