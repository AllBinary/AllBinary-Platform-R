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
# package org.allbinary.game.displayable.canvas

FormUtil.jclass <- JR.newClass("FormUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
FormUtil.jcell_instance <- NULL
FormUtil.jclinitDone <- FALSE
FormUtil.jclinit <- function() {
    if (!FormUtil.jclinitDone) {
        FormUtil.jclinitDone <<- TRUE
        FormUtil.jcell_instance <<- FormUtil.jnew_0()
    }
    invisible(NULL)
}
FormUtil.jstatic_instance <- function() { FormUtil.jclinit(); FormUtil.jcell_instance }
FormUtil.jsetstatic_instance <- function(jvalue) { FormUtil.jclinit(); FormUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FormUtil.jfields <- function(this) {
    invisible(NULL)
}
FormUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FormUtil.jfields(this)
    invisible(this)
}
FormUtil.jnew_0 <- function() { this <- JR.newObject(FormUtil.jclass); FormUtil.jinit_0(this); this }

FormUtil.jm_getInstance_0 <- function() {
        return(FormUtil.jstatic_instance())
}

FormUtil.jvm_createFormRectangle_0 <- function(this) {
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        pointFactory <- PointFactory.jm_getInstance_0()
        rectangle <- Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", 30, 10), JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - 30), JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - 35))
        return(rectangle)
}
JR.defineMethod(FormUtil.jclass, "jm_createFormRectangle_0", FormUtil.jvm_createFormRectangle_0)



