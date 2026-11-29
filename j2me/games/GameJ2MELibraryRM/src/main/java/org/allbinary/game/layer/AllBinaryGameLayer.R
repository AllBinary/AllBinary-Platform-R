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

AllBinaryGameLayer.jclass <- JR.newClass("AllBinaryGameLayer", function() AllBinaryLayer.jclass, function() list(ViewPositionEventListenerInterface.jclass, OpenGLSurfaceChangedInterface.jclass),
    list(commonStrings = NULL, basicSetColorUtil = NULL, RED = NULL, paintable = NULL, gameKeyEventList = NULL), FALSE)
AllBinaryGameLayer.jclinitDone <- FALSE
AllBinaryGameLayer.jclinit <- function() {
    if (!AllBinaryGameLayer.jclinitDone) {
        AllBinaryGameLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryGameLayer.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    this$RED <- JR.get(BasicColorFactory.jm_getInstance_0(), "RED")
    this$paintable <- AllBinaryGameLayer.jm_createPaintable_0()
    this$gameKeyEventList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

AllBinaryGameLayer.jinit_3 <- function(this, name, layerInfo, viewPosition) {
        AllBinaryLayer.jinit_3(this, name, layerInfo, viewPosition)
        AllBinaryGameLayer.jfields(this)
    invisible(this)
}
AllBinaryGameLayer.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AllBinaryGameLayer.jclass); AllBinaryGameLayer.jinit_3(this, jp1, jp2, jp3); this }

AllBinaryGameLayer.jm_createPaintable_0 <- function() {
        if (SWTUtil.jstatic_isSWT()) {
            return(SWTBlackPaintable.jnew_0())
        }
        return(NullPaintable.jm_getInstance_0())
}

AllBinaryGameLayer.jvm_set_1 <- function(this, gl) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_set_1", AllBinaryGameLayer.jvm_set_1)

AllBinaryGameLayer.jvm_move_0 <- function(this) {
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_move_0", AllBinaryGameLayer.jvm_move_0)

AllBinaryGameLayer.jvm_getGameKeyEventList_0 <- function(this) {
        return(this$gameKeyEventList)
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_getGameKeyEventList_0", AllBinaryGameLayer.jvm_getGameKeyEventList_0)

AllBinaryGameLayer.jvm_processInput_1 <- function(this, allBinaryLayerManager) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_processInput_1", AllBinaryGameLayer.jvm_processInput_1)

AllBinaryGameLayer.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_processTick_1", AllBinaryGameLayer.jvm_processTick_1)

AllBinaryGameLayer.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_onEvent_1", AllBinaryGameLayer.jvm_onEvent_1)

AllBinaryGameLayer.jvm_onViewPositionChangeEvent_0 <- function(this) {
        JR.send(this, "jm_onChangeEvent_1", this$viewPositionEvent)
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_onViewPositionChangeEvent_0", AllBinaryGameLayer.jvm_onViewPositionChangeEvent_0)

AllBinaryGameLayer.jvm_onChangeEvent_1 <- function(this, layerManagerEvent) {
        if (GameLayerUtil.jm_isOnScreen_1(this)) {
            JR.send(this, "jm_setVisible_1", TRUE)
        } else {
            JR.send(this, "jm_setVisible_1", FALSE)
        }
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_onChangeEvent_1", AllBinaryGameLayer.jvm_onChangeEvent_1)

AllBinaryGameLayer.jvm_paintFirst_1 <- function(this, graphics) {
        JR.send(this$paintable, "jm_paint_1", graphics)
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_paintFirst_1", AllBinaryGameLayer.jvm_paintFirst_1)

AllBinaryGameLayer.jvm_paintDebug_1 <- function(this, graphics) {
        viewPosition <- JR.send(this, "jm_getViewPosition_0")
        viewX <- JR.send(viewPosition, "jm_getX_0")
        viewY <- JR.send(viewPosition, "jm_getY_0")
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, this$RED)
        JR.send(graphics, "jm_drawRect_4", viewX, viewY, JR.send(this, "jm_getWidth_0"), JR.send(this, "jm_getHeight_0"))
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_paintDebug_1", AllBinaryGameLayer.jvm_paintDebug_1)

AllBinaryGameLayer.jvm_setWidth_1 <- function(this, width) {
        JR.sendSuper(AllBinaryGameLayer.jclass, this, "jm_setLayerWidth_1", width)
        JR.send(this, "jm_setHalfWidth_1", JR.shr(width, 1))
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_setWidth_1", AllBinaryGameLayer.jvm_setWidth_1)

AllBinaryGameLayer.jvm_setHeight_1 <- function(this, height) {
        JR.sendSuper(AllBinaryGameLayer.jclass, this, "jm_setLayerHeight_1", height)
        JR.send(this, "jm_setHalfHeight_1", JR.shr(height, 1))
}
JR.defineMethod(AllBinaryGameLayer.jclass, "jm_setHeight_1", AllBinaryGameLayer.jvm_setHeight_1)



