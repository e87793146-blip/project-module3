<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Квест</title>
</head>
<body>
<div class="container py-4 py-xl-5">
    <div class="row gy-4 gy-md-0">
        <div class="col-md-6 d-md-flex align-items-md-center">
            <form method="post">
                <c:if test="${question==1}">
                    <h2 class="fw-bold">Ты потерял память. Принять вызов НЛО?</h2>
                    <ul>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="answer" value=1
                                   id="answer11">
                            <label class="form-check-label" for="answer11">
                                Принять вызов
                            </label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="answer" value=2
                                   id="answer12">
                            <label class="form-check-label" for="answer12">
                                Отклонить вызов
                            </label>
                        </div>
                    </ul>
                </c:if>
                <c:if test="${question==2}">
                    <h2 class="fw-bold">Ты принял вызов. Поднимаешься на мостик к капитану?</h2>
                    <ul>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="answer" value=1
                                   id="answer21">
                            <label class="form-check-label" for="answer21">
                                Подняться на мостик
                            </label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="answer" value=2
                                   id="answer22">
                            <label class="form-check-label" for="answer22">
                                Отказаться подниматься на мостик
                            </label>
                        </div>
                    </ul>
                </c:if>
                <c:if test="${question==3}">
                    <h2 class="fw-bold">Ты поднялся на мостик. Ты кто?</h2>
                    <ul>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="answer" value=1
                                   id="answer31">
                            <label class="form-check-label" for="answer31">
                                Рассказать правду о себе
                            </label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="answer" value=2
                                   id="answer32">
                            <label class="form-check-label" for="answer32">
                                Солгать о себе
                            </label>
                        </div>
                    </ul>
                </c:if>
                <c:if test="${question==null}">
                    <h2 class="fw-bold">${message}</h2>
                </c:if>

                <input type="hidden" name="question" value="${question}">

                <c:choose>
                    <c:when test="${question!=null}">
                        <button name="game" class="btn btn-primary btn-lg me-2" role="button" id="submit"
                                class="btn btn-success">
                            Ответить
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button id="submit" class="btn btn-warning">Новая игра</button>
                    </c:otherwise>
                </c:choose>

                <h4 class="fw-bold">Статистика:</h4>
                <p>Имя в игре: ${name}</p>
                <p>Количество игр: ${numberOfGames}</p>

            </form>

            <div style="max-width: 350px;"></div>
        </div>
    </div>
</div>
</body>
</html>
