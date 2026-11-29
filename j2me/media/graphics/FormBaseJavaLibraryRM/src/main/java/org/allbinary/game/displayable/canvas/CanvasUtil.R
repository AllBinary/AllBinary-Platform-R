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

CanvasUtil.jclass <- JR.newClass("CanvasUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
CanvasUtil.jclinitDone <- FALSE
CanvasUtil.jclinit <- function() {
    if (!CanvasUtil.jclinitDone) {
        CanvasUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CanvasUtil.jfields <- function(this) {
    invisible(NULL)
}

CanvasUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CanvasUtil.jfields(this)
    invisible(this)
}
CanvasUtil.jnew_0 <- function() { this <- JR.newObject(CanvasUtil.jclass); CanvasUtil.jinit_0(this); this }

CanvasUtil.jm_getKeyName_1 <- function(key) {
        commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
        if (JR.same(key, Canvas.jstatic_UP())) {
            return(JR.get(commonPhoneStrings, "UP"))
        } else if (JR.same(key, Canvas.jstatic_DOWN())) {
            return(JR.get(commonPhoneStrings, "DOWN"))
        } else if (JR.same(key, Canvas.jstatic_RIGHT())) {
            return(JR.get(commonPhoneStrings, "RIGHT"))
        } else if (JR.same(key, Canvas.jstatic_LEFT())) {
            return(JR.get(commonPhoneStrings, "LEFT"))
        } else if (JR.same(key, Canvas.jstatic_FIRE())) {
            return(JR.get(commonPhoneStrings, "FIRE"))
        }
        return("UNKNOWN KEY")
}



