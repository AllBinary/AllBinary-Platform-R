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
# package org.allbinary.game.layer

GameLayerUtil.jclass <- JR.newClass("GameLayerUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
GameLayerUtil.jclinitDone <- FALSE
GameLayerUtil.jclinit <- function() {
    if (!GameLayerUtil.jclinitDone) {
        GameLayerUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameLayerUtil.jfields <- function(this) {
    invisible(NULL)
}

GameLayerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameLayerUtil.jfields(this)
    invisible(this)
}
GameLayerUtil.jnew_0 <- function() { this <- JR.newObject(GameLayerUtil.jclass); GameLayerUtil.jinit_0(this); this }

GameLayerUtil.jm_isOnScreen_1 <- function(layer) {
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        viewPosition <- JR.send(layer, "jm_getViewPosition_0")
        return(GameLayerUtil.jm_isInside_8(JR.send(viewPosition, "jm_getX_0"), JR.send(viewPosition, "jm_getY_0"), JR.send(viewPosition, "jm_getX2_0"), JR.send(viewPosition, "jm_getY2_0"), 0, 0, JR.send(displayInfo, "jm_getLastWidth_0"), JR.send(displayInfo, "jm_getLastHeight_0")))
}

GameLayerUtil.jm_isInside_8 <- function(rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) {
        if (rectX1 > rect2X1 && rectX2 < rect2X2 && rectY1 > rect2Y1 && rectY2 < rect2Y2) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}



