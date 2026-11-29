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
# package org.allbinary.input

KeyUtil.jclass <- JR.newClass("KeyUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
KeyUtil.jclinitDone <- FALSE
KeyUtil.jclinit <- function() {
    if (!KeyUtil.jclinitDone) {
        KeyUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyUtil.jfields <- function(this) {
    invisible(NULL)
}

KeyUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeyUtil.jfields(this)
    invisible(this)
}
KeyUtil.jnew_0 <- function() { this <- JR.newObject(KeyUtil.jclass); KeyUtil.jinit_0(this); this }

KeyUtil.jm_isNormallyDisplayed_1 <- function(keyCode) {
        repeat {
            jswitch1 <- keyCode
            jmatched1 <- FALSE
            jdefault1 <- !(FALSE || JR.equals(jswitch1, KeyEvent.jstatic_VK_SPACE()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_COMMA()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_MINUS()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_PERIOD()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SLASH()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_0()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_1()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_2()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_3()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_4()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_5()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_6()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_7()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_8()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_9()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SEMICOLON()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_EQUALS()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_A()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_B()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_C()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_D()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_E()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_F()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_G()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_H()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_I()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_J()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_K()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_L()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_M()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_N()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_O()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_P()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_Q()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_R()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_S()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_T()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_U()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_V()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_W()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_X()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_Y()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_Z()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_OPEN_BRACKET()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_BACK_SLASH()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_CLOSE_BRACKET()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD0()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD1()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD2()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD3()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD4()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD5()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD6()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD7()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD8()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD9()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_MULTIPLY()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_ADD()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SEPARATER()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SUBTRACT()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_DECIMAL()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_DIVIDE()))
            if (jmatched1 || JR.equals(jswitch1, KeyEvent.jstatic_VK_SPACE()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_COMMA()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_MINUS()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_PERIOD()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SLASH()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_0()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_1()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_2()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_3()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_4()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_5()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_6()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_7()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_8()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_9()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SEMICOLON()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_EQUALS()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_A()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_B()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_C()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_D()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_E()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_F()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_G()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_H()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_I()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_J()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_K()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_L()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_M()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_N()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_O()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_P()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_Q()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_R()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_S()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_T()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_U()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_V()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_W()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_X()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_Y()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_Z()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_OPEN_BRACKET()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_BACK_SLASH()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_CLOSE_BRACKET()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD0()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD1()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD2()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD3()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD4()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD5()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD6()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD7()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD8()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_NUMPAD9()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_MULTIPLY()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_ADD()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SEPARATER()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_SUBTRACT()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_DECIMAL()) || JR.equals(jswitch1, KeyEvent.jstatic_VK_DIVIDE())) {
            jmatched1 <- TRUE
                return(TRUE)
            }
            if (jmatched1 || jdefault1) {
            jmatched1 <- TRUE
                return(FALSE)
            }
            break
        }
}



