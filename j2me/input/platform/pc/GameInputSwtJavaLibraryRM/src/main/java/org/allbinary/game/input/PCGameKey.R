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

PCGameKey.jclass <- JR.newClass("PCGameKey", function() Input.jclass, function() list(),
    list(), FALSE)
PCGameKey.jclinitDone <- FALSE
PCGameKey.jclinit <- function() {
    if (!PCGameKey.jclinitDone) {
        PCGameKey.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PCGameKey.jfields <- function(this) {
    invisible(NULL)
}

PCGameKey.jinit_2 <- function(this, keyCode, name) {
        Input.jinit_2(this, keyCode, name)
        PCGameKey.jfields(this)
        id <- JR.send(this, "jm_getId_0")
        if (id >= 0) {
            JR.send(InputFactory.jm_getInstance_0(), "jm_add_2", id, this)
        }
    invisible(this)
}
PCGameKey.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PCGameKey.jclass); PCGameKey.jinit_2(this, jp1, jp2); this }

PCGameKey.jvm_toString_0 <- function(this) {
        return(JR.concat("PCGameKey: ", JR.str(JR.sendSuper(PCGameKey.jclass, this, "jm_toString_0"))))
}
JR.defineMethod(PCGameKey.jclass, "jm_toString_0", PCGameKey.jvm_toString_0)

PCGameKey.jm_getString_1 <- function(keyCode) {
        input <- JR.send(InputFactory.jm_getInstance_0(), "jm_getInstanceById_1", keyCode)
        if (!is.null(input)) {
            return(JR.send(input, "jm_getName_0"))
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}



