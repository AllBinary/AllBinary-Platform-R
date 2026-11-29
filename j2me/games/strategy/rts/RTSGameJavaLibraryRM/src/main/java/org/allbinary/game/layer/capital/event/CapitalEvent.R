# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

CapitalEvent.jclass <- JR.newClass("CapitalEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(value = 0), FALSE)
CapitalEvent.jclinitDone <- FALSE
CapitalEvent.jclinit <- function() {
    if (!CapitalEvent.jclinitDone) {
        CapitalEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CapitalEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CapitalEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        CapitalEvent.jfields(this)
    invisible(this)
}
CapitalEvent.jnew_1 <- function(jp1) { this <- JR.newObject(CapitalEvent.jclass); CapitalEvent.jinit_1(this, jp1); this }

CapitalEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "CapitalEvent: Value: \n")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getValue_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(CapitalEvent.jclass, "jm_toString_0", CapitalEvent.jvm_toString_0)

CapitalEvent.jvm_getValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(CapitalEvent.jclass, "jm_getValue_0", CapitalEvent.jvm_getValue_0)

CapitalEvent.jvm_setValue_1 <- function(this, value) {
        this$value <- value
}
JR.defineMethod(CapitalEvent.jclass, "jm_setValue_1", CapitalEvent.jvm_setValue_1)



