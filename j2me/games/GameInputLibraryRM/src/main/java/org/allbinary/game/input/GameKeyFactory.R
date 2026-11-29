#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.input

GameKeyFactory.jclass <- JR.newClass("GameKeyFactory", function() JObject.jclass, function() list(),
    list(NONE = NULL, UP = NULL, DOWN = NULL, LEFT = NULL, RIGHT = NULL, KEY_POUND = NULL, KEY_STAR = NULL, KEY_NUM0 = NULL, KEY_NUM1 = NULL, KEY_NUM2 = NULL, KEY_NUM3 = NULL, KEY_NUM4 = NULL, KEY_NUM5 = NULL, KEY_NUM6 = NULL, KEY_NUM7 = NULL, KEY_NUM8 = NULL, KEY_NUM9 = NULL, GAME_A = NULL, GAME_B = NULL, GAME_C = NULL, GAME_D = NULL, FIRE = NULL, LEVEL_DOWN = NULL, LEVEL_UP = NULL), FALSE)
GameKeyFactory.jcell_instance <- NULL
GameKeyFactory.jclinitDone <- FALSE
GameKeyFactory.jclinit <- function() {
    if (!GameKeyFactory.jclinitDone) {
        GameKeyFactory.jclinitDone <<- TRUE
        GameKeyFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameKeyFactory.jstatic_instance <- function() { GameKeyFactory.jclinit(); GameKeyFactory.jcell_instance }
GameKeyFactory.jsetstatic_instance <- function(jvalue) { GameKeyFactory.jclinit(); GameKeyFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameKeyFactory.jfields <- function(this) {
    this$NONE <- GameKey.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 1), "None")
    this$UP <- GameKey.jnew_2(Canvas.jstatic_UP(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "UP"))
    this$DOWN <- GameKey.jnew_2(Canvas.jstatic_DOWN(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "DOWN"))
    this$LEFT <- GameKey.jnew_2(Canvas.jstatic_LEFT(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "LEFT"))
    this$RIGHT <- GameKey.jnew_2(Canvas.jstatic_RIGHT(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "RIGHT"))
    this$KEY_POUND <- GameKey.jnew_2(Canvas.jstatic_KEY_POUND(), "POUND")
    this$KEY_STAR <- GameKey.jnew_2(Canvas.jstatic_KEY_STAR(), "STAR")
    this$KEY_NUM0 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM0(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
    this$KEY_NUM1 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM1(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "ONE"))
    this$KEY_NUM2 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM2(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "TWO"))
    this$KEY_NUM3 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM3(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "THREE"))
    this$KEY_NUM4 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM4(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "FOUR"))
    this$KEY_NUM5 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM5(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "FIVE"))
    this$KEY_NUM6 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM6(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "SIX"))
    this$KEY_NUM7 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM7(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "SEVEN"))
    this$KEY_NUM8 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM8(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "EIGHT"))
    this$KEY_NUM9 <- GameKey.jnew_2(Canvas.jstatic_KEY_NUM9(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "NINE"))
    this$GAME_A <- GameKey.jnew_2(Canvas.jstatic_GAME_A(), "Game A")
    this$GAME_B <- GameKey.jnew_2(Canvas.jstatic_GAME_B(), "Game B")
    this$GAME_C <- GameKey.jnew_2(Canvas.jstatic_GAME_C(), "Game C")
    this$GAME_D <- GameKey.jnew_2(Canvas.jstatic_GAME_D(), "Game D")
    this$FIRE <- GameKey.jnew_2(Canvas.jstatic_FIRE(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "FIRE"))
    this$LEVEL_DOWN <- GameKey.jnew_2(JR.i32(Canvas.jstatic_KEY_NUM9() + 1), "Cheat Level Up")
    this$LEVEL_UP <- GameKey.jnew_2(JR.i32(Canvas.jstatic_KEY_NUM9() + 2), "Cheat Level Down")
    invisible(NULL)
}
GameKeyFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameKeyFactory.jfields(this)
    invisible(this)
}
GameKeyFactory.jnew_0 <- function() { this <- JR.newObject(GameKeyFactory.jclass); GameKeyFactory.jinit_0(this); this }

GameKeyFactory.jm_getInstance_0 <- function() {
        if (JR.same(GameKeyFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameKeyFactory.jsetstatic_instance(GameKeyFactory.jnew_0())
        }
        return(GameKeyFactory.jstatic_instance())
}



