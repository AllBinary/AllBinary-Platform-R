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
# package org.allbinary.game.graphics.hud

HudGraphicsPosition.jclass <- JR.newClass("HudGraphicsPosition", function() JObject.jclass, function() list(),
    list(anchor = 0, point = NULL), FALSE)
HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION <- NULL
HudGraphicsPosition.jclinitDone <- FALSE
HudGraphicsPosition.jclinit <- function() {
    if (!HudGraphicsPosition.jclinitDone) {
        HudGraphicsPosition.jclinitDone <<- TRUE
        HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION <<- HudGraphicsPosition.jnew_2(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 9)
    }
    invisible(NULL)
}
HudGraphicsPosition.jstatic_NULL_HUD_GRAPHICS_POSITION <- function() { HudGraphicsPosition.jclinit(); HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION }
HudGraphicsPosition.jsetstatic_NULL_HUD_GRAPHICS_POSITION <- function(jvalue) { HudGraphicsPosition.jclinit(); HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION <<- jvalue; invisible(jvalue) }

HudGraphicsPosition.jfields <- function(this) {
    invisible(NULL)
    this$point <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    invisible(NULL)
}

HudGraphicsPosition.jinit_2 <- function(this, point, anchor) {
    JObject.jinit_0(this)
    HudGraphicsPosition.jfields(this)
        JR.send(this, "jm_setAnchor_1", anchor)
        JR.send(this, "jm_setPoint_1", point)
    invisible(this)
}
HudGraphicsPosition.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HudGraphicsPosition.jclass); HudGraphicsPosition.jinit_2(this, jp1, jp2); this }

HudGraphicsPosition.jvm_getAnchor_0 <- function(this) {
        return(this$anchor)
}
JR.defineMethod(HudGraphicsPosition.jclass, "jm_getAnchor_0", HudGraphicsPosition.jvm_getAnchor_0)

HudGraphicsPosition.jvm_setAnchor_1 <- function(this, anchor) {
        this$anchor <- anchor
}
JR.defineMethod(HudGraphicsPosition.jclass, "jm_setAnchor_1", HudGraphicsPosition.jvm_setAnchor_1)

HudGraphicsPosition.jvm_getPoint_0 <- function(this) {
        return(this$point)
}
JR.defineMethod(HudGraphicsPosition.jclass, "jm_getPoint_0", HudGraphicsPosition.jvm_getPoint_0)

HudGraphicsPosition.jvm_setPoint_1 <- function(this, point) {
        this$point <- point
}
JR.defineMethod(HudGraphicsPosition.jclass, "jm_setPoint_1", HudGraphicsPosition.jvm_setPoint_1)



