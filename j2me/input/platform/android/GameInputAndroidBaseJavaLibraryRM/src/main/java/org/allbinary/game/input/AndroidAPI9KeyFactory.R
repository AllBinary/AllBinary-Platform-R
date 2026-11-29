# Generated Code Do Not Modify
# package org.allbinary.game.input

AndroidAPI9KeyFactory.jclass <- JR.newClass("AndroidAPI9KeyFactory", function() AndroidKeyFactory.jclass, function() list(),
    list(), FALSE)
AndroidAPI9KeyFactory.jcell_instance <- NULL
AndroidAPI9KeyFactory.jclinitDone <- FALSE
AndroidAPI9KeyFactory.jclinit <- function() {
    if (!AndroidAPI9KeyFactory.jclinitDone) {
        AndroidAPI9KeyFactory.jclinitDone <<- TRUE
        AndroidAPI9KeyFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
AndroidAPI9KeyFactory.jstatic_instance <- function() { AndroidAPI9KeyFactory.jclinit(); AndroidAPI9KeyFactory.jcell_instance }
AndroidAPI9KeyFactory.jsetstatic_instance <- function(jvalue) { AndroidAPI9KeyFactory.jclinit(); AndroidAPI9KeyFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AndroidAPI9KeyFactory.jfields <- function(this) {
    invisible(NULL)
}

AndroidAPI9KeyFactory.jinit_0 <- function(this) {
    AndroidKeyFactory.jinit_0(this)
    AndroidAPI9KeyFactory.jfields(this)
        this$KEYCODE_BUTTON_L1 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_L1(), "BUTTON L1")
        this$KEYCODE_BUTTON_R1 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_R1(), "BUTTON R1")
        this$KEYCODE_BUTTON_THUMBR <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_THUMBR(), "BUTTON THUMBR")
        this$KEYCODE_BUTTON_THUMBL <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_THUMBL(), "BUTTON THUMBL")
        this$KEYCODE_BUTTON_START <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_START(), "BUTTON START")
        this$KEYCODE_BUTTON_MODE <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_MODE(), "BUTTON MODE")
        this$KEYCODE_BUTTON_B <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_B(), "BUTTON B")
        this$KEYCODE_BUTTON_A <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_A(), "BUTTON A")
        this$KEYCODE_BUTTON_X <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_X(), "BUTTON X")
        this$KEYCODE_BUTTON_Y <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_Y(), "BUTTON Y")
        this$KEYCODE_BUTTON_L2 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_L2(), "BUTTON L2")
        this$KEYCODE_BUTTON_R2 <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_R2(), "BUTTON R2")
        this$KEYCODE_BUTTON_SELECT <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_SELECT(), "BUTTON SELECT")
        this$KEYCODE_BUTTON_C <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_C(), "BUTTON C")
        this$KEYCODE_BUTTON_Z <- AndroidGameKey.jnew_2(KeyEvent.jstatic_KEYCODE_BUTTON_Z(), "BUTTON Z")
    invisible(this)
}
AndroidAPI9KeyFactory.jnew_0 <- function() { this <- JR.newObject(AndroidAPI9KeyFactory.jclass); AndroidAPI9KeyFactory.jinit_0(this); this }

AndroidAPI9KeyFactory.jm_getInstance_0 <- function() {
        if (JR.same(AndroidAPI9KeyFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            AndroidAPI9KeyFactory.jsetstatic_instance(AndroidAPI9KeyFactory.jnew_0())
        }
        return(AndroidAPI9KeyFactory.jstatic_instance())
}



