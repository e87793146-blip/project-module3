<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<body content="text/html;charset=UTF-8">
<h2 class="fw-bold">Пролог</h2>
<div>
    Ты стоишь в космическом порту и готов подняться на борт<br/>
    своего корабля. Разве ты не об этом мечтал? Стать капитаном<br/>
    галактического судна с экипажем, который будет совершать<br/>
    подвиги под твоим командованием.<br/>
    Так что вперед!<br/>
</div>

<h2 class="fw-bold">Знакомство с экипажем</h2>
<div>
    Когда ты поднялся на борт корабля, тебя приветствовала девушка с черной папкой в руках:<br/>
    - Здравствуйте, командир! Я Зинаида - ваша помощница. Видите? Там в углу пьет кофе<br/>
    наш штурман - сержант Перегарный Шлейф, под штурвалом спит наш бортмеханик - Черный Богдан,<br/>
    а фотографирует его Сергей Стальная Пятка - наш навигатор.<br/>
    А как обращаться к вам?<br/>
</div>

<form class="form-horizontal" method="post" >
    <%--    <label class="col-md-4 control-label" for="name">Name</label>--%>
    <div class="col-md-4" style="margin-top: 20px">
        <input
                id="name"
                name="name"
                type="text"
        <%--                value="${requestScope.user.login}"--%>
                placeholder="your name"
                class="form-control input-md"
                required="">
        <button id="introduce" name="introduce" class="btn btn-success">Представиться</button>
    </div>
</form>
</body>
