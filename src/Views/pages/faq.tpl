{* Incluye el header con el menú dinámico *}
{include file="templates/header.tpl"}

<div class="container my-5">
    <h1 class="mb-4 text-center">Preguntas Frecuentes</h1>

    {* Recorremos la lista de preguntas y respuestas *}
    {foreach from=$faqList item=faq}
        <div class="card mb-3 shadow-sm">
            <div class="card-header bg-primary text-white fw-bold">
                {$faq.question}
            </div>
            <div class="card-body">
                <p class="mb-0">{$faq.answer}</p>
            </div>
        </div>
    {/foreach}
</div>

{* Incluye el footer con información de contacto y redes sociales *}
{include file="templates/footer.tpl"}
