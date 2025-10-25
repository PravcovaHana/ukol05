[#ftl]
[#import "/spring.ftl" as spring]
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
        <form class="registrace" action="/" method="post">
            <h1>Registrace na letní dětský tábor</h1>
            <label for="jmeno" class="radek">Jméno:</label>
            [@spring.formInput path="form.jmeno" attributes="required='true'" /]
            <div class="error">[@spring.showErrors "<br>"/]</div>
            <label for="prijmeni" class="radek">Příjmení:</label>
            [@spring.formInput path="form.prijmeni" attributes="required='true'" /]
            <div class="error">[@spring.showErrors "<br>"/]</div>
            <label for="datumNarozeni" class="radek">Datum narození:</label>
            [@spring.formInput path="form.datumNarozeni" fieldType="date" attributes="required='true'; " /]
            <div class="error">[@spring.showErrors "<br>"/]</div>
            <div class="radek">Pohlaví:</div>
            <div class="skupina">
                <div>
                    <input id="pohlavi_1" type="radio" name="pohlavi" value="DIVKA" [#if form.pohlavi! == "DIVKA"]checked[/#if]/>
                    <label for="pohlavi_1">Dívka</label>
                </div>
                <div>
                    <input id="pohlavi_2" type="radio" name="pohlavi" value="CHLAPEC" [#if form.pohlavi! == "CHLAPEC"]checked[/#if]/>
                    <label for="pohlavi_2">Chlapec</label>
                </div>
            </div>
            [@spring.bind "form.pohlavi"/]
            <div class="error">[@spring.showErrors "<br>"/]</div>
            <label for="turnus" class="radek">Termín:</label>
            [@spring.formSingleSelect path="form.turnus" options={
            "": "",
            "turnus-1": "1. - 7. července",
            "turnus-2": "8. - 14. července",
            "turnus-3": "15. - 21. července",
            "turnus-4": "22. - 28. červenec",
            "turnus-5": "29. července - 4. srpna",
            "turnus-6": "5. - 11. srpna",
            "turnus-7": "12. - 18. srpna",
            "turnus-8": "19. - 25. srpna"
            } /]
            <div class="error">[@spring.showErrors "<br>"/]</div>
            <label for="email" class="radek">E-mail na rodiče:</label>
            [@spring.formInput path="form.email" fieldType="email" /]
            <div class="error">[@spring.showErrors "<br>"/]</div>
            <label for="telefon" class="radek">Telefonní číslo na rodiče:</label>
            [@spring.formInput path="form.telefon" /]
            <div class="error">[@spring.showErrors "<br>"/]</div>

            <div class="radek controls">
                <button type="submit">Objednat</button>
            </div>
        </form>
    </main>
</body>
</html>
