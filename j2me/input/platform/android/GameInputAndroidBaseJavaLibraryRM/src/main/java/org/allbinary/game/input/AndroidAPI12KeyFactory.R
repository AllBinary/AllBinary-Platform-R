# Generated Code Do Not Modify
# package org.allbinary.game.input

AndroidAPI12KeyFactory.jclass <- JR.newClass("AndroidAPI12KeyFactory", function() AndroidAPI9KeyFactory.jclass, function() list(),
    list(), FALSE)
AndroidAPI12KeyFactory.jcell_instance12 <- NULL
AndroidAPI12KeyFactory.jclinitDone <- FALSE
AndroidAPI12KeyFactory.jclinit <- function() {
    if (!AndroidAPI12KeyFactory.jclinitDone) {
        AndroidAPI12KeyFactory.jclinitDone <<- TRUE
        AndroidAPI12KeyFactory.jcell_instance12 <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
AndroidAPI12KeyFactory.jstatic_instance12 <- function() { AndroidAPI12KeyFactory.jclinit(); AndroidAPI12KeyFactory.jcell_instance12 }
AndroidAPI12KeyFactory.jsetstatic_instance12 <- function(jvalue) { AndroidAPI12KeyFactory.jclinit(); AndroidAPI12KeyFactory.jcell_instance12 <<- jvalue; invisible(jvalue) }

AndroidAPI12KeyFactory.jfields <- function(this) {
    invisible(NULL)
}

AndroidAPI12KeyFactory.jinit_0 <- function(this) {
    AndroidAPI9KeyFactory.jinit_0(this)
    AndroidAPI12KeyFactory.jfields(this)
        this$KEYCODE_BUTTON_1 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_1(), "BUTTON 1")
        this$KEYCODE_BUTTON_10 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_10(), "BUTTON 10")
        this$KEYCODE_BUTTON_11 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_11(), "BUTTON 11")
        this$KEYCODE_BUTTON_12 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_12(), "BUTTON 12")
        this$KEYCODE_BUTTON_13 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_13(), "BUTTON 13")
        this$KEYCODE_BUTTON_14 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_14(), "BUTTON 14")
        this$KEYCODE_BUTTON_15 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_15(), "BUTTON 15")
        this$KEYCODE_BUTTON_16 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_16(), "BUTTON 16")
        this$KEYCODE_BUTTON_2 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_2(), "BUTTON 2")
        this$KEYCODE_BUTTON_3 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_3(), "BUTTON 3")
        this$KEYCODE_BUTTON_4 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_4(), "BUTTON 4")
        this$KEYCODE_BUTTON_5 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_5(), "BUTTON 5")
        this$KEYCODE_BUTTON_6 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_6(), "BUTTON 6")
        this$KEYCODE_BUTTON_7 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_7(), "BUTTON 7")
        this$KEYCODE_BUTTON_8 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_8(), "BUTTON 8")
        this$KEYCODE_BUTTON_9 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_9(), "BUTTON 9")
    invisible(this)
}
AndroidAPI12KeyFactory.jnew_0 <- function() { this <- JR.newObject(AndroidAPI12KeyFactory.jclass); AndroidAPI12KeyFactory.jinit_0(this); this }

AndroidAPI12KeyFactory.jm_getAPI12Instance_0 <- function() {
        if (JR.same(AndroidAPI12KeyFactory.jstatic_instance12(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            AndroidAPI12KeyFactory.jsetstatic_instance12(AndroidAPI12KeyFactory.jnew_0())
        }
        return(AndroidAPI12KeyFactory.jstatic_instance12())
}



