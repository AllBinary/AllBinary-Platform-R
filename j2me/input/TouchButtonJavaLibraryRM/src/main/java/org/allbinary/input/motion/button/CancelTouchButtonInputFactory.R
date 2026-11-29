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

CancelTouchButtonInputFactory.jclass <- JR.newClass("CancelTouchButtonInputFactory", function() JObject.jclass, function() list(),
    list(cancelInputArray = NULL), FALSE)
CancelTouchButtonInputFactory.jcell_instance <- NULL
CancelTouchButtonInputFactory.jclinitDone <- FALSE
CancelTouchButtonInputFactory.jclinit <- function() {
    if (!CancelTouchButtonInputFactory.jclinitDone) {
        CancelTouchButtonInputFactory.jclinitDone <<- TRUE
        CancelTouchButtonInputFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
CancelTouchButtonInputFactory.jstatic_instance <- function() { CancelTouchButtonInputFactory.jclinit(); CancelTouchButtonInputFactory.jcell_instance }
CancelTouchButtonInputFactory.jsetstatic_instance <- function(jvalue) { CancelTouchButtonInputFactory.jclinit(); CancelTouchButtonInputFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CancelTouchButtonInputFactory.jfields <- function(this) {
    this$cancelInputArray <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    invisible(NULL)
}

CancelTouchButtonInputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CancelTouchButtonInputFactory.jfields(this)
        basicTouchInputFactory <- BasicTouchInputFactory.jm_getInstance_0()
        {
            index <- JR.i32(JR.alength(this$cancelInputArray) - 1)
            while (index >= 0) {
            JR.aset(this$cancelInputArray, index, JR.get(basicTouchInputFactory, "NONE"))
                index <- JR.i32(index - 1)
            }
        }
        JR.aset(this$cancelInputArray, JR.send(JR.get(basicTouchInputFactory, "UP"), "jm_getSourceId_0"), JR.get(basicTouchInputFactory, "DOWN"))
        JR.aset(this$cancelInputArray, JR.send(JR.get(basicTouchInputFactory, "DOWN"), "jm_getSourceId_0"), JR.get(basicTouchInputFactory, "UP"))
        JR.aset(this$cancelInputArray, JR.send(JR.get(basicTouchInputFactory, "LEFT"), "jm_getSourceId_0"), JR.get(basicTouchInputFactory, "RIGHT"))
        JR.aset(this$cancelInputArray, JR.send(JR.get(basicTouchInputFactory, "RIGHT"), "jm_getSourceId_0"), JR.get(basicTouchInputFactory, "LEFT"))
    invisible(this)
}
CancelTouchButtonInputFactory.jnew_0 <- function() { this <- JR.newObject(CancelTouchButtonInputFactory.jclass); CancelTouchButtonInputFactory.jinit_0(this); this }

CancelTouchButtonInputFactory.jm_getInstance_0 <- function() {
        if (JR.same(CancelTouchButtonInputFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            CancelTouchButtonInputFactory.jsetstatic_instance(CancelTouchButtonInputFactory.jnew_0())
        }
        return(CancelTouchButtonInputFactory.jstatic_instance())
}

CancelTouchButtonInputFactory.jvm_getCancel_1 <- function(this, touchButtonInput) {
        return(JR.aget(this$cancelInputArray, JR.send(touchButtonInput, "jm_getSourceId_0")))
}
JR.defineMethod(CancelTouchButtonInputFactory.jclass, "jm_getCancel_1", CancelTouchButtonInputFactory.jvm_getCancel_1)



