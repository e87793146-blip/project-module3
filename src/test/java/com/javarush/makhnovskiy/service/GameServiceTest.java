package com.javarush.makhnovskiy.service;

import com.javarush.makhnovskiy.BaseTest;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;

import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class GameServiceTest extends BaseTest {

    protected static GameService gameService;

    @BeforeAll
    static void beforeAll() {
        gameService = new GameService();
    }

    @Test
    void whenCheckAnswerThenReturnCorrectAnswer() {
        gameService.checkAnswer("1", "1", session);
        verify(session).setAttribute("question", 2);

        gameService.checkAnswer("1", "2", session);
        verify(session).setAttribute("question", null);
        verify(session).setAttribute("message", "Ты отклонил вызов. Поражение");
    }

    @Test
    void whenSetNumberOfGamesThenNumberIncreased() {
        when(session.getAttribute("numberOfGames")).thenReturn(0);
        gameService.setNumberOfGames(session);
        verify(session).setAttribute("numberOfGames", 1);
    }
}