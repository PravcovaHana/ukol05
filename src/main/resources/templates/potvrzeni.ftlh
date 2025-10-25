[#ftl]
<!DOCTYPE html>
<html lang="cs">
<head>
    <meta charset="UTF-8">
    <title>Registrace na letní dětský tábor</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" type="image/png" href="/images/favicon.png">
    <link rel="stylesheet" href="/css/style.css" />
</head>
<body>
    <main>
        <div class="registrace">
            <h1>Potvrzení registrace na letní dětský tábor</h1>
            <label for="jmeno" class="radek"><b>Jméno:</b></label>
            <span class="radek">${form.jmeno}</span>
            <label for="prijmeni" class="radek"><b>Příjmení:</b></label>
            <span class="radek">${form.prijmeni}</span>
            <label for="datumNarozeni" class="radek"><b>Datum narození:</b></label>
            <span class="radek">${form.datumNarozeni?string["dd.MM.yyyy"]}</span>
            <div class="radek"><b>Pohlaví:</b></div>
            <span class="radek">[#if form.pohlavi! == "DIVKA"]Dívka[#else]Chlapec[/#if]</span>
            <label for="turnus" class="radek"><b>Termín:</b></label>
            <span class="radek">
                [#if form.turnus! == "turnus-1"]
                    1. - 7. července
                [#elseif form.turnus! == "turnus-2"]
                    8. - 14. července
                [#elseif form.turnus! == "turnus-3"]
                    15. - 21. července
                [#elseif form.turnus! == "turnus-4"]
                    22. - 28. červenec
                [#elseif form.turnus! == "turnus-5"]
                    29. července - 4. srpna
                [#elseif form.turnus! == "turnus-6"]
                    5. - 11. srpna
                [#elseif form.turnus! == "turnus-7"]
                    12. - 18. srpna
                [#else]
                    19. - 25. srpna
                [/#if]
            </span>
            [#if form.email?has_content]
                <label for="email" class="radek"><b>E-mail na rodiče:</b></label>
                <span class="radek">${form.email}</span>
            [/#if]
            [#if form.telefon?has_content]
                <label for="telefon" class="radek"><b>Telefonní číslo na rodiče:</b></label>
                <span class="radek">${form.telefon}</span>
            [/#if]
        </div>
        <div>
            <a href="/">◂ Zpět na registraci</a>
        </div>
    </main>
</body>
</html>
