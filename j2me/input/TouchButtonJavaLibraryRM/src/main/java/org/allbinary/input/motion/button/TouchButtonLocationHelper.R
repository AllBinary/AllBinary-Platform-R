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
# package org.allbinary.input.motion.button

TouchButtonLocationHelper.jclass <- JR.newClass("TouchButtonLocationHelper", function() JObject.jclass, function() list(),
    list(totalColumns = 0, totalRows = 0, columnsRemainder = 0, rowsRemainder = 0, columnsRemainderHalf = 0, rowsRemainderHalf = 0), FALSE)
TouchButtonLocationHelper.jclinitDone <- FALSE
TouchButtonLocationHelper.jclinit <- function() {
    if (!TouchButtonLocationHelper.jclinitDone) {
        TouchButtonLocationHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonLocationHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TouchButtonLocationHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchButtonLocationHelper.jfields(this)
        buttonSize <- JR.get(CommonButtons.jm_getInstance_0(), "STANDARD_BUTTON_SIZE")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        this$totalColumns <- Math.jm_round_1(JR.send(displayInfo, "jm_getLastWidth_0") / buttonSize)
        this$totalRows <- Math.jm_round_1(JR.send(displayInfo, "jm_getLastHeight_0") / buttonSize)
        this$columnsRemainder <- JR.irem(JR.send(displayInfo, "jm_getLastWidth_0"), buttonSize)
        this$columnsRemainderHalf <- (JR.shr(this$columnsRemainder, 1))
        this$rowsRemainder <- JR.irem(JR.send(displayInfo, "jm_getLastHeight_0"), buttonSize)
        this$rowsRemainderHalf <- (JR.shr(this$rowsRemainder, 1))
    invisible(this)
}
TouchButtonLocationHelper.jnew_0 <- function() { this <- JR.newObject(TouchButtonLocationHelper.jclass); TouchButtonLocationHelper.jinit_0(this); this }

TouchButtonLocationHelper.jvm_getTotalColumns_0 <- function(this) {
        return(this$totalColumns)
}
JR.defineMethod(TouchButtonLocationHelper.jclass, "jm_getTotalColumns_0", TouchButtonLocationHelper.jvm_getTotalColumns_0)

TouchButtonLocationHelper.jvm_getTotalRows_0 <- function(this) {
        return(this$totalRows)
}
JR.defineMethod(TouchButtonLocationHelper.jclass, "jm_getTotalRows_0", TouchButtonLocationHelper.jvm_getTotalRows_0)

TouchButtonLocationHelper.jvm_getColumnsRemainder_0 <- function(this) {
        return(this$columnsRemainder)
}
JR.defineMethod(TouchButtonLocationHelper.jclass, "jm_getColumnsRemainder_0", TouchButtonLocationHelper.jvm_getColumnsRemainder_0)

TouchButtonLocationHelper.jvm_getRowsRemainder_0 <- function(this) {
        return(this$rowsRemainder)
}
JR.defineMethod(TouchButtonLocationHelper.jclass, "jm_getRowsRemainder_0", TouchButtonLocationHelper.jvm_getRowsRemainder_0)

TouchButtonLocationHelper.jvm_getColumnsRemainderHalf_0 <- function(this) {
        return(this$columnsRemainderHalf)
}
JR.defineMethod(TouchButtonLocationHelper.jclass, "jm_getColumnsRemainderHalf_0", TouchButtonLocationHelper.jvm_getColumnsRemainderHalf_0)

TouchButtonLocationHelper.jvm_getRowsRemainderHalf_0 <- function(this) {
        return(this$rowsRemainderHalf)
}
JR.defineMethod(TouchButtonLocationHelper.jclass, "jm_getRowsRemainderHalf_0", TouchButtonLocationHelper.jvm_getRowsRemainderHalf_0)

TouchButtonLocationHelper.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "totalColumns: ")
        JR.send(stringBuffer, "jm_appendint_1", this$totalColumns)
        JR.send(stringBuffer, "jm_append_1", " totalRows: ")
        JR.send(stringBuffer, "jm_appendint_1", this$totalRows)
        JR.send(stringBuffer, "jm_append_1", " columnsRemainder: ")
        JR.send(stringBuffer, "jm_appendint_1", this$columnsRemainder)
        JR.send(stringBuffer, "jm_append_1", " rowsRemainder: ")
        JR.send(stringBuffer, "jm_appendint_1", this$rowsRemainder)
        JR.send(stringBuffer, "jm_append_1", " columnsRemainderHalf: ")
        JR.send(stringBuffer, "jm_appendint_1", this$columnsRemainderHalf)
        JR.send(stringBuffer, "jm_append_1", " rowsRemainderHalf: ")
        JR.send(stringBuffer, "jm_appendint_1", this$rowsRemainderHalf)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TouchButtonLocationHelper.jclass, "jm_toString_0", TouchButtonLocationHelper.jvm_toString_0)



