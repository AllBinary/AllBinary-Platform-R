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

PCKeyFactory.jclass <- JR.newClass("PCKeyFactory", function() JObject.jclass, function() list(),
    list(keyEventWrapper = NULL, UNKNOWN = NULL, ENTER = NULL, j_A = NULL, j_B = NULL, j_C = NULL, j_D = NULL, j_E = NULL, j_F = NULL, j_G = NULL, j_H = NULL, j_I = NULL, j_J = NULL, j_K = NULL, j_L = NULL, j_M = NULL, j_N = NULL, j_O = NULL, j_P = NULL, j_Q = NULL, j_R = NULL, j_S = NULL, j_T = NULL, j_U = NULL, j_V = NULL, j_W = NULL, j_X = NULL, j_Y = NULL, j_Z = NULL, a = NULL, b = NULL, c = NULL, d = NULL, e = NULL, f = NULL, g = NULL, h = NULL, i = NULL, j = NULL, k = NULL, l = NULL, m = NULL, n = NULL, o = NULL, p = NULL, q = NULL, r = NULL, s = NULL, t = NULL, u = NULL, v = NULL, w = NULL, x = NULL, y = NULL, z = NULL, ZERO = NULL, ONE = NULL, TWO = NULL, THREE = NULL, FOUR = NULL, FIVE = NULL, SIX = NULL, SEVEN = NULL, EIGHT = NULL, NINE = NULL, DPAD_UP = NULL, DPAD_DOWN = NULL, DPAD_LEFT = NULL, DPAD_RIGHT = NULL, DPAD_UP2 = NULL, DPAD_DOWN2 = NULL, DPAD_LEFT2 = NULL, DPAD_RIGHT2 = NULL, COMMA = NULL, SPACE = NULL, DEL = NULL, STAR = NULL, QUESTION = NULL, PERIOD = NULL, ESCAPE = NULL, BACK_SPACE = NULL), FALSE)
PCKeyFactory.jcell_SINGLETON <- NULL
PCKeyFactory.jclinitDone <- FALSE
PCKeyFactory.jclinit <- function() {
    if (!PCKeyFactory.jclinitDone) {
        PCKeyFactory.jclinitDone <<- TRUE
        PCKeyFactory.jcell_SINGLETON <<- PCKeyFactory.jnew_0()
    }
    invisible(NULL)
}
PCKeyFactory.jstatic_SINGLETON <- function() { PCKeyFactory.jclinit(); PCKeyFactory.jcell_SINGLETON }
PCKeyFactory.jsetstatic_SINGLETON <- function(jvalue) { PCKeyFactory.jclinit(); PCKeyFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

PCKeyFactory.jfields <- function(this) {
    this$keyEventWrapper <- ABKeyEventWrapper.jm_getInstance_0()
    this$UNKNOWN <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_UNDEFINED"), "UNKNOWN")
    this$ENTER <- PCGameKey.jnew_2(5, "Enter")
    this$j_A <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_A"), "A")
    this$j_B <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_B"), "B")
    this$j_C <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_C"), "C")
    this$j_D <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_D"), "D")
    this$j_E <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_E"), "E")
    this$j_F <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_F"), "F")
    this$j_G <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_G"), "G")
    this$j_H <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_H"), "H")
    this$j_I <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_I"), "I")
    this$j_J <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_J"), "J")
    this$j_K <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_K"), "K")
    this$j_L <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_L"), "L")
    this$j_M <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_M"), "M")
    this$j_N <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_N"), "N")
    this$j_O <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_O"), "O")
    this$j_P <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_P"), "P")
    this$j_Q <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_Q"), "Q")
    this$j_R <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_R"), "R")
    this$j_S <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_S"), "S")
    this$j_T <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_T"), "T")
    this$j_U <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_U"), "U")
    this$j_V <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_V"), "V")
    this$j_W <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_W"), "W")
    this$j_X <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_X"), "X")
    this$j_Y <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_Y"), "Y")
    this$j_Z <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_Z"), "Z")
    this$a <- PCGameKey.jnew_2(97, "a")
    this$b <- PCGameKey.jnew_2(98, "b")
    this$c <- PCGameKey.jnew_2(99, "c")
    this$d <- PCGameKey.jnew_2(100, "d")
    this$e <- PCGameKey.jnew_2(101, "e")
    this$f <- PCGameKey.jnew_2(102, "f")
    this$g <- PCGameKey.jnew_2(103, "g")
    this$h <- PCGameKey.jnew_2(104, "h")
    this$i <- PCGameKey.jnew_2(105, "i")
    this$j <- PCGameKey.jnew_2(106, "j")
    this$k <- PCGameKey.jnew_2(107, "k")
    this$l <- PCGameKey.jnew_2(108, "l")
    this$m <- PCGameKey.jnew_2(109, "m")
    this$n <- PCGameKey.jnew_2(110, "n")
    this$o <- PCGameKey.jnew_2(111, "o")
    this$p <- PCGameKey.jnew_2(112, "p")
    this$q <- PCGameKey.jnew_2(113, "q")
    this$r <- PCGameKey.jnew_2(114, "r")
    this$s <- PCGameKey.jnew_2(115, "s")
    this$t <- PCGameKey.jnew_2(116, "t")
    this$u <- PCGameKey.jnew_2(117, "u")
    this$v <- PCGameKey.jnew_2(118, "v")
    this$w <- PCGameKey.jnew_2(119, "w")
    this$x <- PCGameKey.jnew_2(120, JR.get(PositionStrings.jm_getInstance_0(), "X"))
    this$y <- PCGameKey.jnew_2(121, JR.get(PositionStrings.jm_getInstance_0(), "Y"))
    this$z <- PCGameKey.jnew_2(122, "z")
    this$ZERO <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_0"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
    this$ONE <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_1"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "ONE"))
    this$TWO <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_2"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "TWO"))
    this$THREE <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_3"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "THREE"))
    this$FOUR <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_4"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "FOUR"))
    this$FIVE <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_5"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "FIVE"))
    this$SIX <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_6"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "SIX"))
    this$SEVEN <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_7"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "SEVEN"))
    this$EIGHT <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_8"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "EIGHT"))
    this$NINE <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_9"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "NINE"))
    this$DPAD_UP <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_UP"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "UP"))
    this$DPAD_DOWN <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_DOWN"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "DOWN"))
    this$DPAD_LEFT <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_LEFT"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "LEFT"))
    this$DPAD_RIGHT <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_RIGHT"), JR.get(CommonPhoneStrings.jm_getInstance_0(), "RIGHT"))
    this$DPAD_UP2 <- this$DPAD_UP
    this$DPAD_DOWN2 <- this$DPAD_DOWN
    this$DPAD_LEFT2 <- this$DPAD_LEFT
    this$DPAD_RIGHT2 <- this$DPAD_RIGHT
    this$COMMA <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_COMMA"), "COMMA")
    this$SPACE <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_SPACE"), "SPACE")
    this$DEL <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_DELETE"), "DEL")
    this$STAR <- PCGameKey.jnew_2(42, JR.get(CommonPhoneStrings.jm_getInstance_0(), "STAR"))
    this$QUESTION <- PCGameKey.jnew_2(47, "?")
    this$PERIOD <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_PERIOD"), JR.get(CommonSeps.jm_getInstance_0(), "PERIOD"))
    this$ESCAPE <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_ESCAPE"), "Esc")
    this$BACK_SPACE <- PCGameKey.jnew_2(JR.get(this$keyEventWrapper, "VK_BACK_SPACE"), "Backspace")
    invisible(NULL)
}
PCKeyFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PCKeyFactory.jfields(this)
    invisible(this)
}
PCKeyFactory.jnew_0 <- function() { this <- JR.newObject(PCKeyFactory.jclass); PCKeyFactory.jinit_0(this); this }

PCKeyFactory.jm_getInstance_0 <- function() {
        return(PCKeyFactory.jstatic_SINGLETON())
}

PCKeyFactory.jvm_isSubmission_1 <- function(this, input) {
        if (JR.same(input, this$ENTER)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isSubmission_1", PCKeyFactory.jvm_isSubmission_1)

PCKeyFactory.jvm_isDelete_1 <- function(this, input) {
        if (JR.same(input, this$DEL)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isDelete_1", PCKeyFactory.jvm_isDelete_1)

PCKeyFactory.jvm_isBackSpace_1 <- function(this, input) {
        if (JR.same(input, this$BACK_SPACE)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isBackSpace_1", PCKeyFactory.jvm_isBackSpace_1)

PCKeyFactory.jvm_isUp_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_UP) || JR.same(input, this$DPAD_UP2)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isUp_1", PCKeyFactory.jvm_isUp_1)

PCKeyFactory.jvm_isDown_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_DOWN) || JR.same(input, this$DPAD_DOWN2)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isDown_1", PCKeyFactory.jvm_isDown_1)

PCKeyFactory.jvm_isLeft_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_LEFT) || JR.same(input, this$DPAD_LEFT2)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isLeft_1", PCKeyFactory.jvm_isLeft_1)

PCKeyFactory.jvm_isRight_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_RIGHT) || JR.same(input, this$DPAD_RIGHT2)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isRight_1", PCKeyFactory.jvm_isRight_1)

PCKeyFactory.jvm_isEnter_1 <- function(this, input) {
        if (JR.same(input, this$ENTER)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(PCKeyFactory.jclass, "jm_isEnter_1", PCKeyFactory.jvm_isEnter_1)



