# Generated Code Do Not Modify
# package org.allbinary.game.input

AndroidGameKey.jclass <- JR.newClass("AndroidGameKey", function() Input.jclass, function() list(),
    list(), FALSE)
AndroidGameKey.jclinitDone <- FALSE
AndroidGameKey.jclinit <- function() {
    if (!AndroidGameKey.jclinitDone) {
        AndroidGameKey.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidGameKey.jfields <- function(this) {
    invisible(NULL)
}

AndroidGameKey.jinit_2 <- function(this, keyCode, name) {
        Input.jinit_2(this, keyCode, name)
        AndroidGameKey.jfields(this)
        inputFactory <- InputFactory.jm_getInstance_0()
        JR.aset(JR.get(inputFactory, "inputIntegerArray"), JR.send(this, "jm_getId_0"), this)
    invisible(this)
}
AndroidGameKey.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AndroidGameKey.jclass); AndroidGameKey.jinit_2(this, jp1, jp2); this }

AndroidGameKey.jvm_toString_0 <- function(this) {
        return(JR.concat("AndroidGameKey: ", JR.str(JR.sendSuper(AndroidGameKey.jclass, this, "jm_toString_0"))))
}
JR.defineMethod(AndroidGameKey.jclass, "jm_toString_0", AndroidGameKey.jvm_toString_0)

AndroidGameKey.jm_getString_1 <- function(keyCode) {
        input <- JR.send(InputFactory.jm_getInstance_0(), "jm_getInstanceById_1", keyCode)
        if (!is.null(input)) {
            return(JR.send(input, "jm_getName_0"))
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}



