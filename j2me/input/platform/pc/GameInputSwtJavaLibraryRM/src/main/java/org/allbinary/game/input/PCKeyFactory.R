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
    list(UNKNOWN = NULL, ENTER = NULL, j_A = NULL, j_B = NULL, j_C = NULL, j_D = NULL, j_E = NULL, j_F = NULL, j_G = NULL, j_H = NULL, j_I = NULL, j_J = NULL, j_K = NULL, j_L = NULL, j_M = NULL, j_N = NULL, j_O = NULL, j_P = NULL, j_Q = NULL, j_R = NULL, j_S = NULL, j_T = NULL, j_U = NULL, j_V = NULL, j_W = NULL, j_X = NULL, j_Y = NULL, j_Z = NULL, a = NULL, b = NULL, c = NULL, d = NULL, e = NULL, f = NULL, g = NULL, h = NULL, i = NULL, j = NULL, k = NULL, l = NULL, m = NULL, n = NULL, o = NULL, p = NULL, q = NULL, r = NULL, s = NULL, t = NULL, u = NULL, v = NULL, w = NULL, x = NULL, y = NULL, z = NULL, ZERO = NULL, ONE = NULL, TWO = NULL, THREE = NULL, FOUR = NULL, FIVE = NULL, SIX = NULL, SEVEN = NULL, EIGHT = NULL, NINE = NULL, DPAD_UP = NULL, DPAD_DOWN = NULL, DPAD_LEFT = NULL, DPAD_RIGHT = NULL, DPAD_UP2 = NULL, DPAD_DOWN2 = NULL, DPAD_LEFT2 = NULL, DPAD_RIGHT2 = NULL, COMMA = NULL, SPACE = NULL, DEL = NULL, STAR = NULL, QUESTION = NULL, PERIOD = NULL, ESCAPE = NULL, BACK_SPACE = NULL), FALSE)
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
    this$UNKNOWN <- PCGameKey.jnew_2(254, "UNKNOWN")
    this$ENTER <- PCGameKey.jnew_2(13, "Enter")
    this$j_A <- PCGameKey.jnew_2(65, "A")
    this$j_B <- PCGameKey.jnew_2(66, "B")
    this$j_C <- PCGameKey.jnew_2(67, "C")
    this$j_D <- PCGameKey.jnew_2(68, "D")
    this$j_E <- PCGameKey.jnew_2(69, "E")
    this$j_F <- PCGameKey.jnew_2(70, "F")
    this$j_G <- PCGameKey.jnew_2(71, "G")
    this$j_H <- PCGameKey.jnew_2(72, "H")
    this$j_I <- PCGameKey.jnew_2(73, "I")
    this$j_J <- PCGameKey.jnew_2(74, "J")
    this$j_K <- PCGameKey.jnew_2(75, "K")
    this$j_L <- PCGameKey.jnew_2(76, "L")
    this$j_M <- PCGameKey.jnew_2(77, "M")
    this$j_N <- PCGameKey.jnew_2(78, "N")
    this$j_O <- PCGameKey.jnew_2(79, "O")
    this$j_P <- PCGameKey.jnew_2(80, "P")
    this$j_Q <- PCGameKey.jnew_2(81, "Q")
    this$j_R <- PCGameKey.jnew_2(82, "R")
    this$j_S <- PCGameKey.jnew_2(83, "S")
    this$j_T <- PCGameKey.jnew_2(84, "T")
    this$j_U <- PCGameKey.jnew_2(85, "U")
    this$j_V <- PCGameKey.jnew_2(86, "V")
    this$j_W <- PCGameKey.jnew_2(87, "W")
    this$j_X <- PCGameKey.jnew_2(88, "X")
    this$j_Y <- PCGameKey.jnew_2(89, "Y")
    this$j_Z <- PCGameKey.jnew_2(90, "Z")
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
    this$ZERO <- PCGameKey.jnew_2(48, JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
    this$ONE <- PCGameKey.jnew_2(49, JR.get(CommonPhoneStrings.jm_getInstance_0(), "ONE"))
    this$TWO <- PCGameKey.jnew_2(50, JR.get(CommonPhoneStrings.jm_getInstance_0(), "TWO"))
    this$THREE <- PCGameKey.jnew_2(51, JR.get(CommonPhoneStrings.jm_getInstance_0(), "THREE"))
    this$FOUR <- PCGameKey.jnew_2(52, JR.get(CommonPhoneStrings.jm_getInstance_0(), "FOUR"))
    this$FIVE <- PCGameKey.jnew_2(53, JR.get(CommonPhoneStrings.jm_getInstance_0(), "FIVE"))
    this$SIX <- PCGameKey.jnew_2(54, JR.get(CommonPhoneStrings.jm_getInstance_0(), "SIX"))
    this$SEVEN <- PCGameKey.jnew_2(55, JR.get(CommonPhoneStrings.jm_getInstance_0(), "SEVEN"))
    this$EIGHT <- PCGameKey.jnew_2(56, JR.get(CommonPhoneStrings.jm_getInstance_0(), "EIGHT"))
    this$NINE <- PCGameKey.jnew_2(57, JR.get(CommonPhoneStrings.jm_getInstance_0(), "NINE"))
    this$DPAD_UP <- PCGameKey.jnew_2(38, JR.get(CommonPhoneStrings.jm_getInstance_0(), "UP"))
    this$DPAD_DOWN <- PCGameKey.jnew_2(40, JR.get(CommonPhoneStrings.jm_getInstance_0(), "DOWN"))
    this$DPAD_LEFT <- PCGameKey.jnew_2(37, JR.get(CommonPhoneStrings.jm_getInstance_0(), "LEFT"))
    this$DPAD_RIGHT <- PCGameKey.jnew_2(39, JR.get(CommonPhoneStrings.jm_getInstance_0(), "RIGHT"))
    this$DPAD_UP2 <- this$DPAD_UP
    this$DPAD_DOWN2 <- this$DPAD_DOWN
    this$DPAD_LEFT2 <- this$DPAD_LEFT
    this$DPAD_RIGHT2 <- this$DPAD_RIGHT
    this$COMMA <- PCGameKey.jnew_2(44, "COMMA")
    this$SPACE <- PCGameKey.jnew_2(32, "SPACE")
    this$DEL <- PCGameKey.jnew_2(46, "DEL")
    this$STAR <- PCGameKey.jnew_2(42, JR.get(CommonPhoneStrings.jm_getInstance_0(), "STAR"))
    this$QUESTION <- PCGameKey.jnew_2(47, "?")
    this$PERIOD <- PCGameKey.jnew_2(46, JR.get(CommonSeps.jm_getInstance_0(), "PERIOD"))
    this$ESCAPE <- PCGameKey.jnew_2(27, "Esc")
    this$BACK_SPACE <- PCGameKey.jnew_2(8, "Backspace")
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



