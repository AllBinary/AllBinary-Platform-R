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

J2MEGameKey.jclass <- JR.newClass("J2MEGameKey", function() Input.jclass, function() list(),
    list(), FALSE)
J2MEGameKey.jclinitDone <- FALSE
J2MEGameKey.jclinit <- function() {
    if (!J2MEGameKey.jclinitDone) {
        J2MEGameKey.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

J2MEGameKey.jfields <- function(this) {
    invisible(NULL)
}

J2MEGameKey.jinit_2 <- function(this, key, keyName) {
        Input.jinit_2(this, key, keyName)
        J2MEGameKey.jfields(this)
        id <- JR.send(this, "jm_getId_0")
        if (id >= 0) {
            inputFactory <- InputFactory.jm_getInstance_0()
            JR.send(inputFactory, "jm_add_2", id, this)
        }
    invisible(this)
}
J2MEGameKey.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(J2MEGameKey.jclass); J2MEGameKey.jinit_2(this, jp1, jp2); this }

J2MEGameKey.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "J2MEGameKey: "), "jm_append_1", JR.sendSuper(J2MEGameKey.jclass, this, "jm_toString_0"))))
}
JR.defineMethod(J2MEGameKey.jclass, "jm_toString_0", J2MEGameKey.jvm_toString_0)

J2MEGameKey.jm_getString_1 <- function(keyCode) {
        input <- JR.send(InputFactory.jm_getInstance_0(), "jm_getInstanceById_1", keyCode)
        if (!is.null(input)) {
            return(JR.send(input, "jm_getName_0"))
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}



