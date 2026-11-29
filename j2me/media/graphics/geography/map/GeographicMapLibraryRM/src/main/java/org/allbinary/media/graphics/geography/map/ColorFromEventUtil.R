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
# package org.allbinary.media.graphics.geography.map

ColorFromEventUtil.jclass <- JR.newClass("ColorFromEventUtil", function() JObject.jclass, function() list(),
    list(YELLOW = NULL, COLOR_INT = 0), FALSE)
ColorFromEventUtil.jcell_instance <- NULL
ColorFromEventUtil.jclinitDone <- FALSE
ColorFromEventUtil.jclinit <- function() {
    if (!ColorFromEventUtil.jclinitDone) {
        ColorFromEventUtil.jclinitDone <<- TRUE
        ColorFromEventUtil.jcell_instance <<- ColorFromEventUtil.jnew_0()
    }
    invisible(NULL)
}
ColorFromEventUtil.jstatic_instance <- function() { ColorFromEventUtil.jclinit(); ColorFromEventUtil.jcell_instance }
ColorFromEventUtil.jsetstatic_instance <- function(jvalue) { ColorFromEventUtil.jclinit(); ColorFromEventUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ColorFromEventUtil.jfields <- function(this) {
    this$YELLOW <- JR.get(BasicColorFactory.jm_getInstance_0(), "YELLOW")
    this$COLOR_INT <- JR.send(this$YELLOW, "jm_intValue_0")
    invisible(NULL)
}
ColorFromEventUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorFromEventUtil.jfields(this)
    invisible(this)
}
ColorFromEventUtil.jnew_0 <- function() { this <- JR.newObject(ColorFromEventUtil.jclass); ColorFromEventUtil.jinit_0(this); this }

ColorFromEventUtil.jm_getInstance_0 <- function() {
        return(ColorFromEventUtil.jstatic_instance())
}

ColorFromEventUtil.jvm_getForegroundColor_1 <- function(this, gameCanvasInterface) {
        color <- this$YELLOW
        geographicMapCompositeInterface <- JR.send(gameCanvasInterface, "jm_getLayerManager_0")
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        if (!is.null(geographicMapInterface)) {
            foregroundBasicColor <- JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0")
            color <- foregroundBasicColor
        }
        return(color)
}
JR.defineMethod(ColorFromEventUtil.jclass, "jm_getForegroundColor_1", ColorFromEventUtil.jvm_getForegroundColor_1)



