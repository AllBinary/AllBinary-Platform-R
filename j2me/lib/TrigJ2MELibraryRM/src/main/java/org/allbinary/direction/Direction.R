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
# package org.allbinary.direction

Direction.jclass <- JR.newClass("Direction", function() JObject.jclass, function() list(),
    list(name = NULL, otherName = NULL, value = 0, frameFactor = 0), FALSE)
Direction.jcell_directionArray <- NULL
Direction.jclinitDone <- FALSE
Direction.jclinit <- function() {
    if (!Direction.jclinitDone) {
        Direction.jclinitDone <<- TRUE
        Direction.jcell_directionArray <<- JR.newArray(NULL, 13)
    }
    invisible(NULL)
}
Direction.jstatic_directionArray <- function() { Direction.jclinit(); Direction.jcell_directionArray }
Direction.jsetstatic_directionArray <- function(jvalue) { Direction.jclinit(); Direction.jcell_directionArray <<- jvalue; invisible(jvalue) }

Direction.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Direction.jinit_4 <- function(this, name, otherName, value, frameFactor) {
    JObject.jinit_0(this)
    Direction.jfields(this)
        this$name <- name
        this$otherName <- otherName
        this$value <- value
        this$frameFactor <- frameFactor
        JR.aset(Direction.jstatic_directionArray(), value, this)
    invisible(this)
}
Direction.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(Direction.jclass); Direction.jinit_4(this, jp1, jp2, jp3, jp4); this }

Direction.jm_getInstance_1 <- function(direction) {
        return(JR.aget(Direction.jstatic_directionArray(), direction))
}

Direction.jvm_getValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(Direction.jclass, "jm_getValue_0", Direction.jvm_getValue_0)

Direction.jvm_getFrameFactor_0 <- function(this) {
        return(this$frameFactor)
}
JR.defineMethod(Direction.jclass, "jm_getFrameFactor_0", Direction.jvm_getFrameFactor_0)

Direction.jvm_getOtherName_0 <- function(this) {
        return(this$otherName)
}
JR.defineMethod(Direction.jclass, "jm_getOtherName_0", Direction.jvm_getOtherName_0)

Direction.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(Direction.jclass, "jm_getName_0", Direction.jvm_getName_0)

Direction.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Direction: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Or: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getOtherName_0"))
        JR.send(stringBuffer, "jm_append_1", " Value: ")
        JR.send(stringBuffer, "jm_appendint_1", this$value)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Direction.jclass, "jm_toString_0", Direction.jvm_toString_0)



