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
# package org.allbinary.logic.java.character

CharArrayFactory.jclass <- JR.newClass("CharArrayFactory", function() JObject.jclass, function() list(),
    list(zeroCharArray = NULL), FALSE)
CharArrayFactory.jcell_instance <- NULL
CharArrayFactory.jclinitDone <- FALSE
CharArrayFactory.jclinit <- function() {
    if (!CharArrayFactory.jclinitDone) {
        CharArrayFactory.jclinitDone <<- TRUE
        CharArrayFactory.jcell_instance <<- CharArrayFactory.jnew_0()
    }
    invisible(NULL)
}
CharArrayFactory.jstatic_instance <- function() { CharArrayFactory.jclinit(); CharArrayFactory.jcell_instance }
CharArrayFactory.jsetstatic_instance <- function(jvalue) { CharArrayFactory.jclinit(); CharArrayFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CharArrayFactory.jfields <- function(this) {
    this$zeroCharArray <- JR.newArray(0, 0)
    invisible(NULL)
}
CharArrayFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CharArrayFactory.jfields(this)
    invisible(this)
}
CharArrayFactory.jnew_0 <- function() { this <- JR.newObject(CharArrayFactory.jclass); CharArrayFactory.jinit_0(this); this }

CharArrayFactory.jm_getInstance_0 <- function() {
        return(CharArrayFactory.jstatic_instance())
}

CharArrayFactory.jvm_getZeroCharArray_0 <- function(this) {
        return(this$zeroCharArray)
}
JR.defineMethod(CharArrayFactory.jclass, "jm_getZeroCharArray_0", CharArrayFactory.jvm_getZeroCharArray_0)



