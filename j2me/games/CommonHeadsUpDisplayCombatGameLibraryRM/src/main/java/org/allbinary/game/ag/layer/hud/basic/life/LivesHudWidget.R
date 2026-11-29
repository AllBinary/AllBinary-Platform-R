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
# package org.allbinary.game.ag.layer.hud.basic.life

LivesHudWidget.jclass <- JR.newClass("LivesHudWidget", function() BasicHud.jclass, function() list(PaintableInterface.jclass),
    list(lifeInterface = NULL, xArray = NULL, animationInterface = NULL), FALSE)
LivesHudWidget.jclinitDone <- FALSE
LivesHudWidget.jclinit <- function() {
    if (!LivesHudWidget.jclinitDone) {
        LivesHudWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LivesHudWidget.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LivesHudWidget.jinit_4 <- function(this, animationInterface, lifeInterface, location, direction) {
        BasicHud.jinit_4(this, location, direction, 2, JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
        LivesHudWidget.jfields(this)
        this$lifeInterface <- lifeInterface
        size <- JR.send(JR.send(this, "jm_getLifeInterface_0"), "jm_getMaxlives_0")
        this$xArray <- JR.newArray(0, size)
        this$animationInterface <- animationInterface
        this$updateMaxWidth <- JR.imul(JR.send(this$lifeInterface, "jm_getMaxlives_0"), 16)
        this$updateMaxHeight <- 16
    invisible(this)
}
LivesHudWidget.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(LivesHudWidget.jclass); LivesHudWidget.jinit_4(this, jp1, jp2, jp3, jp4); this }

LivesHudWidget.jvm_updateMeasurement_1 <- function(this, graphics) {
        JR.sendSuper(LivesHudWidget.jclass, this, "jm_updateMeasurement_1", graphics)
        maxLives <- JR.send(JR.send(this, "jm_getLifeInterface_0"), "jm_getMaxlives_0")
        {
            index <- 0
            while (index < maxLives) {
            JR.aset(this$xArray, index, JR.i32(JR.send(this, "jm_getX_0") + (JR.imul(index, 16))))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(LivesHudWidget.jclass, "jm_updateMeasurement_1", LivesHudWidget.jvm_updateMeasurement_1)

LivesHudWidget.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        JR.sendSuper(LivesHudWidget.jclass, this, "jm_onDisplayChangeEvent_1", displayChangeEvent)
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(LivesHudWidget.jclass, "jm_onDisplayChangeEvent_1", LivesHudWidget.jvm_onDisplayChangeEvent_1)

LivesHudWidget.jvm_setX_1 <- function(this, x) {
        JR.sendSuper(LivesHudWidget.jclass, this, "jm_setX_1", x)
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(LivesHudWidget.jclass, "jm_setX_1", LivesHudWidget.jvm_setX_1)

LivesHudWidget.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        {
            index <- JR.send(JR.send(this, "jm_getLifeInterface_0"), "jm_get_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(this$animationInterface, "jm_paintXY_3", graphics, JR.aget(this$xArray, index), JR.send(this, "jm_getY_0"))
            }
        }
}
JR.defineMethod(LivesHudWidget.jclass, "jm_paint_1", LivesHudWidget.jvm_paint_1)

LivesHudWidget.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(LivesHudWidget.jclass, "jm_paintThreed_1", LivesHudWidget.jvm_paintThreed_1)

LivesHudWidget.jvm_getLifeInterface_0 <- function(this) {
        return(this$lifeInterface)
}
JR.defineMethod(LivesHudWidget.jclass, "jm_getLifeInterface_0", LivesHudWidget.jvm_getLifeInterface_0)



