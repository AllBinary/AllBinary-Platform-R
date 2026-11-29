# Generated Code Do Not Modify
# package org.allbinary.game.input

AndroidNumberKeyToJ2MECanvasNumberKey.jclass <- JR.newClass("AndroidNumberKeyToJ2MECanvasNumberKey", function() JObject.jclass, function() list(),
    list(), FALSE)
AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap <- NULL
AndroidNumberKeyToJ2MECanvasNumberKey.jclinitDone <- FALSE
AndroidNumberKeyToJ2MECanvasNumberKey.jclinit <- function() {
    if (!AndroidNumberKeyToJ2MECanvasNumberKey.jclinitDone) {
        AndroidNumberKeyToJ2MECanvasNumberKey.jclinitDone <<- TRUE
        AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap <<- JR.newArray(0, 17)
    }
    invisible(NULL)
}
AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap <- function() { AndroidNumberKeyToJ2MECanvasNumberKey.jclinit(); AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap }
AndroidNumberKeyToJ2MECanvasNumberKey.jsetstatic_androidtoJavaMicroEditionKeyMap <- function(jvalue) { AndroidNumberKeyToJ2MECanvasNumberKey.jclinit(); AndroidNumberKeyToJ2MECanvasNumberKey.jcell_androidtoJavaMicroEditionKeyMap <<- jvalue; invisible(jvalue) }

AndroidNumberKeyToJ2MECanvasNumberKey.jfields <- function(this) {
    invisible(NULL)
}

AndroidNumberKeyToJ2MECanvasNumberKey.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidNumberKeyToJ2MECanvasNumberKey.jfields(this)
    invisible(this)
}
AndroidNumberKeyToJ2MECanvasNumberKey.jnew_0 <- function() { this <- JR.newObject(AndroidNumberKeyToJ2MECanvasNumberKey.jclass); AndroidNumberKeyToJ2MECanvasNumberKey.jinit_0(this); this }

AndroidNumberKeyToJ2MECanvasNumberKey.jm_init_0 <- function() {
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_0(), Canvas.jstatic_KEY_NUM0())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_1(), Canvas.jstatic_KEY_NUM1())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_2(), Canvas.jstatic_KEY_NUM2())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_3(), Canvas.jstatic_KEY_NUM3())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_4(), Canvas.jstatic_KEY_NUM4())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_5(), Canvas.jstatic_KEY_NUM5())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_6(), Canvas.jstatic_KEY_NUM6())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_7(), Canvas.jstatic_KEY_NUM7())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_8(), Canvas.jstatic_KEY_NUM8())
        JR.aset(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), KeyEvent.jstatic_KEYCODE_9(), Canvas.jstatic_KEY_NUM9())
}

AndroidNumberKeyToJ2MECanvasNumberKey.jm_getKey_1 <- function(key) {
        if (key < JR.alength(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap())) {
            value <- JR.aget(AndroidNumberKeyToJ2MECanvasNumberKey.jstatic_androidtoJavaMicroEditionKeyMap(), key)
            if (value != 0) {
                return(value)
            }
        }
        return(key)
}



