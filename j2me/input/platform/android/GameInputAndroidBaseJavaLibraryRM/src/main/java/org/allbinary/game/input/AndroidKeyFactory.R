# Generated Code Do Not Modify
# package org.allbinary.game.input

AndroidKeyFactory.jclass <- JR.newClass("AndroidKeyFactory", function() ActivityFractureUtil.jclass, function() list(),
    list(logUtil = NULL, UNKNOWN = NULL, KEYCODE_BUTTON_L1 = NULL, KEYCODE_BUTTON_R1 = NULL, KEYCODE_BUTTON_THUMBR = NULL, KEYCODE_BUTTON_THUMBL = NULL, KEYCODE_BUTTON_START = NULL, KEYCODE_BUTTON_MODE = NULL, KEYCODE_BUTTON_B = NULL, KEYCODE_BUTTON_A = NULL, KEYCODE_BUTTON_X = NULL, KEYCODE_BUTTON_Y = NULL, KEYCODE_BUTTON_L2 = NULL, KEYCODE_BUTTON_R2 = NULL, KEYCODE_BUTTON_SELECT = NULL, KEYCODE_BUTTON_C = NULL, KEYCODE_BUTTON_Z = NULL, KEYCODE_BUTTON_1 = NULL, KEYCODE_BUTTON_10 = NULL, KEYCODE_BUTTON_11 = NULL, KEYCODE_BUTTON_12 = NULL, KEYCODE_BUTTON_13 = NULL, KEYCODE_BUTTON_14 = NULL, KEYCODE_BUTTON_15 = NULL, KEYCODE_BUTTON_16 = NULL, KEYCODE_BUTTON_2 = NULL, KEYCODE_BUTTON_3 = NULL, KEYCODE_BUTTON_4 = NULL, KEYCODE_BUTTON_5 = NULL, KEYCODE_BUTTON_6 = NULL, KEYCODE_BUTTON_7 = NULL, KEYCODE_BUTTON_8 = NULL, KEYCODE_BUTTON_9 = NULL, SOFT_LEFT = NULL, SOFT_RIGHT = NULL, HOME = NULL, BACK = NULL, CALL = NULL, ENDCALL = NULL, ZERO = NULL, ONE = NULL, TWO = NULL, THREE = NULL, FOUR = NULL, FIVE = NULL, SIX = NULL, SEVEN = NULL, EIGHT = NULL, NINE = NULL, STAR = NULL, POUND = NULL, DPAD_UP = NULL, DPAD_DOWN = NULL, DPAD_LEFT = NULL, DPAD_RIGHT = NULL, DPAD_CENTER = NULL, VOLUME_UP = NULL, VOLUME_DOWN = NULL, POWER = NULL, CAMERA = NULL, CLEAR = NULL, A = NULL, B = NULL, C = NULL, D = NULL, E = NULL, F = NULL, G = NULL, H = NULL, I = NULL, J = NULL, K = NULL, L = NULL, M = NULL, N = NULL, O = NULL, P = NULL, Q = NULL, R = NULL, S = NULL, T = NULL, U = NULL, V = NULL, W = NULL, X = NULL, Y = NULL, Z = NULL, COMMA = NULL, PERIOD = NULL, ALT_LEFT = NULL, ALT_RIGHT = NULL, SHIFT_LEFT = NULL, SHIFT_RIGHT = NULL, TAB = NULL, SPACE = NULL, SYM = NULL, EXPLORER = NULL, ENVELOPE = NULL, ENTER = NULL, DEL = NULL, GRAVE = NULL, MINUS = NULL, EQUALS = NULL, LEFT_BRACKET = NULL, RIGHT_BRACKET = NULL, BACKSLASH = NULL, SEMICOLON = NULL, APOSTROPHE = NULL, SLASH = NULL, AT = NULL, NUM = NULL, HEADSETHOOK = NULL, FOCUS = NULL, PLUS = NULL, MENU = NULL, NOTIFICATION = NULL, SEARCH = NULL), FALSE)
AndroidKeyFactory.jclinitDone <- FALSE
AndroidKeyFactory.jclinit <- function() {
    if (!AndroidKeyFactory.jclinitDone) {
        AndroidKeyFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidKeyFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$UNKNOWN <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_UNKNOWN(), "UNKNOWN")
    this$KEYCODE_BUTTON_L1 <- this$UNKNOWN
    this$KEYCODE_BUTTON_R1 <- this$UNKNOWN
    this$KEYCODE_BUTTON_THUMBR <- this$UNKNOWN
    this$KEYCODE_BUTTON_THUMBL <- this$UNKNOWN
    this$KEYCODE_BUTTON_START <- this$UNKNOWN
    this$KEYCODE_BUTTON_MODE <- this$UNKNOWN
    this$KEYCODE_BUTTON_B <- this$UNKNOWN
    this$KEYCODE_BUTTON_A <- this$UNKNOWN
    this$KEYCODE_BUTTON_X <- this$UNKNOWN
    this$KEYCODE_BUTTON_Y <- this$UNKNOWN
    this$KEYCODE_BUTTON_L2 <- this$UNKNOWN
    this$KEYCODE_BUTTON_R2 <- this$UNKNOWN
    this$KEYCODE_BUTTON_SELECT <- this$UNKNOWN
    this$KEYCODE_BUTTON_C <- this$UNKNOWN
    this$KEYCODE_BUTTON_Z <- this$UNKNOWN
    this$KEYCODE_BUTTON_1 <- this$UNKNOWN
    this$KEYCODE_BUTTON_10 <- this$UNKNOWN
    this$KEYCODE_BUTTON_11 <- this$UNKNOWN
    this$KEYCODE_BUTTON_12 <- this$UNKNOWN
    this$KEYCODE_BUTTON_13 <- this$UNKNOWN
    this$KEYCODE_BUTTON_14 <- this$UNKNOWN
    this$KEYCODE_BUTTON_15 <- this$UNKNOWN
    this$KEYCODE_BUTTON_16 <- this$UNKNOWN
    this$KEYCODE_BUTTON_2 <- this$UNKNOWN
    this$KEYCODE_BUTTON_3 <- this$UNKNOWN
    this$KEYCODE_BUTTON_4 <- this$UNKNOWN
    this$KEYCODE_BUTTON_5 <- this$UNKNOWN
    this$KEYCODE_BUTTON_6 <- this$UNKNOWN
    this$KEYCODE_BUTTON_7 <- this$UNKNOWN
    this$KEYCODE_BUTTON_8 <- this$UNKNOWN
    this$KEYCODE_BUTTON_9 <- this$UNKNOWN
    this$SOFT_LEFT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SOFT_LEFT(), "SOFT_LEFT")
    this$SOFT_RIGHT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SOFT_RIGHT(), "SOFT_RIGHT")
    this$HOME <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_HOME(), "HOME")
    this$BACK <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BACK(), "BACK")
    this$CALL <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_CALL(), "CALL")
    this$ENDCALL <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_ENDCALL(), "ENDCALL")
    this$ZERO <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_0(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
    this$ONE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_1(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "ONE"))
    this$TWO <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_2(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "TWO"))
    this$THREE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_3(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "THREE"))
    this$FOUR <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_4(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "FOUR"))
    this$FIVE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_5(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "FIVE"))
    this$SIX <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_6(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "SIX"))
    this$SEVEN <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_7(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "SEVEN"))
    this$EIGHT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_8(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "EIGHT"))
    this$NINE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_9(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "NINE"))
    this$STAR <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_STAR(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "STAR"))
    this$POUND <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_POUND(), JR.get(CommonPhoneStrings.jm_getInstance_0(), "POUND"))
    this$DPAD_UP <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_DPAD_UP(), "UP")
    this$DPAD_DOWN <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_DPAD_DOWN(), "DOWN")
    this$DPAD_LEFT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_DPAD_LEFT(), "LEFT")
    this$DPAD_RIGHT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_DPAD_RIGHT(), "RIGHT")
    this$DPAD_CENTER <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_DPAD_CENTER(), "CENTER")
    this$VOLUME_UP <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_VOLUME_UP(), "VOLUME_UP")
    this$VOLUME_DOWN <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_VOLUME_DOWN(), "VOLUME_DOWN")
    this$POWER <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_POWER(), "POWER")
    this$CAMERA <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_CAMERA(), "CAMERA")
    this$CLEAR <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_CLEAR(), "CLEAR")
    this$A <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_A(), "A")
    this$B <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_B(), "B")
    this$C <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_C(), "C")
    this$D <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_D(), "D")
    this$E <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_E(), "E")
    this$F <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_F(), "F")
    this$G <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_G(), "G")
    this$H <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_H(), "H")
    this$I <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_I(), "I")
    this$J <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_J(), "J")
    this$K <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_K(), "K")
    this$L <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_L(), "L")
    this$M <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_M(), "M")
    this$N <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_N(), "N")
    this$O <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_O(), "O")
    this$P <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_P(), "P")
    this$Q <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_Q(), "Q")
    this$R <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_R(), "R")
    this$S <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_S(), "S")
    this$T <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_T(), "T")
    this$U <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_U(), "U")
    this$V <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_V(), "V")
    this$W <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_W(), "W")
    this$X <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_X(), "X")
    this$Y <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_Y(), "Y")
    this$Z <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_Z(), "Z")
    this$COMMA <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_COMMA(), "COMMA")
    this$PERIOD <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_PERIOD(), JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
    this$ALT_LEFT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_ALT_LEFT(), "ALT_LEFT")
    this$ALT_RIGHT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_ALT_RIGHT(), "ALT_RIGHT")
    this$SHIFT_LEFT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SHIFT_LEFT(), "SHIFT_LEFT")
    this$SHIFT_RIGHT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SHIFT_RIGHT(), "SHIFT_RIGHT")
    this$TAB <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_TAB(), "TAB")
    this$SPACE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SPACE(), "SPACE")
    this$SYM <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SYM(), "SYM")
    this$EXPLORER <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_EXPLORER(), "EXPLORER")
    this$ENVELOPE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_ENVELOPE(), "ENVELOPE")
    this$ENTER <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_ENTER(), "ENTER")
    this$DEL <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_DEL(), "DEL")
    this$GRAVE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_GRAVE(), "GRAVE")
    this$MINUS <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_MINUS(), "MINUS")
    this$EQUALS <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_EQUALS(), "EQUALS")
    this$LEFT_BRACKET <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_LEFT_BRACKET(), "LEFT_BRACKET")
    this$RIGHT_BRACKET <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_RIGHT_BRACKET(), "RIGHT_BRACKET")
    this$BACKSLASH <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BACKSLASH(), "BACKSLASH")
    this$SEMICOLON <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SEMICOLON(), "SEMICOLON")
    this$APOSTROPHE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_APOSTROPHE(), "APOSTROPHE")
    this$SLASH <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SLASH(), "SLASH")
    this$AT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_AT(), "AT")
    this$NUM <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_NUM(), "NUM")
    this$HEADSETHOOK <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_HEADSETHOOK(), "HEADSETHOOK")
    this$FOCUS <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_FOCUS(), "FOCUS")
    this$PLUS <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_PLUS(), "PLUS")
    this$MENU <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_MENU(), "MENU")
    this$NOTIFICATION <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_NOTIFICATION(), "NOTIFICATION")
    this$SEARCH <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_SEARCH(), "SEARCH")
    invisible(NULL)
}
AndroidKeyFactory.jinit_0 <- function(this) {
    ActivityFractureUtil.jinit_0(this)
    AndroidKeyFactory.jfields(this)
    invisible(this)
}
AndroidKeyFactory.jnew_0 <- function() { this <- JR.newObject(AndroidKeyFactory.jclass); AndroidKeyFactory.jinit_0(this); this }

AndroidKeyFactory.jvm_init_0 <- function(this) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", "Start/End", this, JR.get(commonStrings, "INIT"))
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_init_0", AndroidKeyFactory.jvm_init_0)

AndroidKeyFactory.jvm_isSubmission_1 <- function(this, input) {
        if (JR.same(input, this$ENTER)) {
            return(TRUE)
        } else if (JR.same(input, this$DPAD_CENTER)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isSubmission_1", AndroidKeyFactory.jvm_isSubmission_1)

AndroidKeyFactory.jvm_isDelete_1 <- function(this, input) {
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isDelete_1", AndroidKeyFactory.jvm_isDelete_1)

AndroidKeyFactory.jvm_isBackSpace_1 <- function(this, input) {
        if (JR.same(input, this$DEL)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isBackSpace_1", AndroidKeyFactory.jvm_isBackSpace_1)

AndroidKeyFactory.jvm_isLeft_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_LEFT)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isLeft_1", AndroidKeyFactory.jvm_isLeft_1)

AndroidKeyFactory.jvm_isRight_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_RIGHT)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isRight_1", AndroidKeyFactory.jvm_isRight_1)

AndroidKeyFactory.jvm_isUp_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_UP)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isUp_1", AndroidKeyFactory.jvm_isUp_1)

AndroidKeyFactory.jvm_isDown_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_DOWN)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isDown_1", AndroidKeyFactory.jvm_isDown_1)

AndroidKeyFactory.jvm_isEnter_1 <- function(this, input) {
        if (JR.same(input, this$DPAD_CENTER)) {
            return(TRUE)
        } else if (JR.same(input, this$ENTER)) {
            return(TRUE)
        } else if (JR.same(input, this$CALL)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AndroidKeyFactory.jclass, "jm_isEnter_1", AndroidKeyFactory.jvm_isEnter_1)



