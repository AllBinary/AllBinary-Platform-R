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
# package org.allbinary.layer

AllBinaryLayer.jclass <- JR.newClass("AllBinaryLayer", function() Layer.jclass, function() list(LayerInterface.jclass),
    list(viewPositionEvent = NULL, halfWidth = 0, halfHeight = 0, name = NULL, viewPosition = NULL), FALSE)
AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER <- NULL
AllBinaryLayer.jcell_TYPE <- NULL
AllBinaryLayer.jclinitDone <- FALSE
AllBinaryLayer.jclinit <- function() {
    if (!AllBinaryLayer.jclinitDone) {
        AllBinaryLayer.jclinitDone <<- TRUE
        AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER <<- AllBinaryLayer.jnew_3(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), RectangleFactory.jstatic_SINGLETON(), ViewPositionBase.jstatic_NULL_VIEW_POSITION())
        AllBinaryLayer.jcell_TYPE <<- "Type: "
    }
    invisible(NULL)
}
AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER <- function() { AllBinaryLayer.jclinit(); AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER }
AllBinaryLayer.jsetstatic_NULL_ALLBINARY_LAYER <- function(jvalue) { AllBinaryLayer.jclinit(); AllBinaryLayer.jcell_NULL_ALLBINARY_LAYER <<- jvalue; invisible(jvalue) }
AllBinaryLayer.jstatic_TYPE <- function() { AllBinaryLayer.jclinit(); AllBinaryLayer.jcell_TYPE }
AllBinaryLayer.jsetstatic_TYPE <- function(jvalue) { AllBinaryLayer.jclinit(); AllBinaryLayer.jcell_TYPE <<- jvalue; invisible(jvalue) }

AllBinaryLayer.jfields <- function(this) {
    this$viewPositionEvent <- ViewPositionEvent.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$viewPosition <- ViewPositionBase.jstatic_NULL_VIEW_POSITION()
    invisible(NULL)
}

AllBinaryLayer.jinit_3 <- function(this, name, rectangle, viewPosition) {
        Layer.jinit_2(this, JR.send(rectangle, "jm_getWidth_0"), JR.send(rectangle, "jm_getHeight_0"))
        AllBinaryLayer.jfields(this)
        localName <- NULL
        localName <- JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", name), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON")), "jm_append_1", Integer.jm_toHexString_1(JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this))))
        this$name <- localName
        point <- JR.send(rectangle, "jm_getPoint_0")
        JR.send(this, "jm_setPosition_3", JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"), JR.send(point, "jm_getZ_0"))
        JR.send(this, "jm_setHalfWidth_1", (JR.shr(JR.send(this, "jm_getWidth_0"), 1)))
        JR.send(this, "jm_setHalfHeight_1", (JR.shr(JR.send(this, "jm_getHeight_0"), 1)))
        this$viewPosition <- viewPosition
        JR.send(this$viewPosition, "jm_setAllbinaryLayer_1", this)
    invisible(this)
}
AllBinaryLayer.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AllBinaryLayer.jclass); AllBinaryLayer.jinit_3(this, jp1, jp2, jp3); this }

AllBinaryLayer.jvm_setPosition_3 <- function(this, x, y, z) {
        JR.sendSuper(AllBinaryLayer.jclass, this, "jm_setPosition_3", x, y, z)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_setPosition_3", AllBinaryLayer.jvm_setPosition_3)

AllBinaryLayer.jvm_moveDXYZ_3 <- function(this, dx, dy, dz) {
        JR.sendSuper(AllBinaryLayer.jclass, this, "jm_moveDXYZ_3", dx, dy, dz)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_moveDXYZ_3", AllBinaryLayer.jvm_moveDXYZ_3)

AllBinaryLayer.jvm_getXP_0 <- function(this) {
        return(JR.sendSuper(AllBinaryLayer.jclass, this, "jm_getXP_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getXP_0", AllBinaryLayer.jvm_getXP_0)

AllBinaryLayer.jvm_getYP_0 <- function(this) {
        return(JR.sendSuper(AllBinaryLayer.jclass, this, "jm_getYP_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getYP_0", AllBinaryLayer.jvm_getYP_0)

AllBinaryLayer.jvm_getZP_0 <- function(this) {
        return(JR.sendSuper(AllBinaryLayer.jclass, this, "jm_getZP_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getZP_0", AllBinaryLayer.jvm_getZP_0)

AllBinaryLayer.jvm_getWidth_0 <- function(this) {
        return(JR.sendSuper(AllBinaryLayer.jclass, this, "jm_getWidth_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getWidth_0", AllBinaryLayer.jvm_getWidth_0)

AllBinaryLayer.jvm_getHeight_0 <- function(this) {
        return(JR.sendSuper(AllBinaryLayer.jclass, this, "jm_getHeight_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getHeight_0", AllBinaryLayer.jvm_getHeight_0)

AllBinaryLayer.jvm_setVisible_1 <- function(this, visible) {
        JR.sendSuper(AllBinaryLayer.jclass, this, "jm_setVisible_1", visible)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_setVisible_1", AllBinaryLayer.jvm_setVisible_1)

AllBinaryLayer.jvm_isVisible_0 <- function(this) {
        return(JR.sendSuper(AllBinaryLayer.jclass, this, "jm_isVisible_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_isVisible_0", AllBinaryLayer.jvm_isVisible_0)

AllBinaryLayer.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(AllBinaryLayer.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_paint_1", AllBinaryLayer.jvm_paint_1)

AllBinaryLayer.jvm_onChangeEvent_1 <- function(this, layerManagerEvent) {
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_onChangeEvent_1", AllBinaryLayer.jvm_onChangeEvent_1)

AllBinaryLayer.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_paintThreed_1", AllBinaryLayer.jvm_paintThreed_1)

AllBinaryLayer.jvm_getX2_0 <- function(this) {
        return(JR.i32(JR.send(this, "jm_getXP_0") + JR.send(this, "jm_getWidth_0")))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getX2_0", AllBinaryLayer.jvm_getX2_0)

AllBinaryLayer.jvm_getY2_0 <- function(this) {
        return(JR.i32(JR.send(this, "jm_getYP_0") + JR.send(this, "jm_getHeight_0")))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getY2_0", AllBinaryLayer.jvm_getY2_0)

AllBinaryLayer.jvm_getZ2_0 <- function(this) {
        return(JR.i32((JR.i64(JR.send(this, "jm_getZP_0") + JR.send(this, "jm_getDepth_0")))))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getZ2_0", AllBinaryLayer.jvm_getZ2_0)

AllBinaryLayer.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getName_0", AllBinaryLayer.jvm_getName_0)

AllBinaryLayer.jvm_setHalfWidth_1 <- function(this, halfWidth) {
        this$halfWidth <- halfWidth
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_setHalfWidth_1", AllBinaryLayer.jvm_setHalfWidth_1)

AllBinaryLayer.jvm_getHalfWidth_0 <- function(this) {
        return(this$halfWidth)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getHalfWidth_0", AllBinaryLayer.jvm_getHalfWidth_0)

AllBinaryLayer.jvm_setHalfHeight_1 <- function(this, halfHeight) {
        this$halfHeight <- halfHeight
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_setHalfHeight_1", AllBinaryLayer.jvm_setHalfHeight_1)

AllBinaryLayer.jvm_getHalfHeight_0 <- function(this) {
        return(this$halfHeight)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getHalfHeight_0", AllBinaryLayer.jvm_getHalfHeight_0)

AllBinaryLayer.jvm_getHalfDepth_0 <- function(this) {
        return(JR.idiv(JR.i32(JR.send(this, "jm_getDepth_0")), 2))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getHalfDepth_0", AllBinaryLayer.jvm_getHalfDepth_0)

AllBinaryLayer.jvm_getViewPosition_0 <- function(this) {
        return(this$viewPosition)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getViewPosition_0", AllBinaryLayer.jvm_getViewPosition_0)

AllBinaryLayer.jvm_setViewPosition_1 <- function(this, viewPosition) {
        this$viewPosition <- viewPosition
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_setViewPosition_1", AllBinaryLayer.jvm_setViewPosition_1)

AllBinaryLayer.jvm_getGroupInterface_0 <- function(this) {
        return(JR.get(BasicGroupFactory.jm_getInstance_0(), "NONE_ARRAY"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getGroupInterface_0", AllBinaryLayer.jvm_getGroupInterface_0)

AllBinaryLayer.jvm_implmentsTickableInterface_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_implmentsTickableInterface_0", AllBinaryLayer.jvm_implmentsTickableInterface_0)

AllBinaryLayer.jvm_implmentsGameInputInterface_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_implmentsGameInputInterface_0", AllBinaryLayer.jvm_implmentsGameInputInterface_0)

AllBinaryLayer.jvm_implmentsArtificialIntelligenceCompositeInterface_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_implmentsArtificialIntelligenceCompositeInterface_0", AllBinaryLayer.jvm_implmentsArtificialIntelligenceCompositeInterface_0)

AllBinaryLayer.jvm_implmentsCollidableInterface_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_implmentsCollidableInterface_0", AllBinaryLayer.jvm_implmentsCollidableInterface_0)

AllBinaryLayer.jvm_implementsThreedInterface_0 <- function(this) {
        return(JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_implementsThreedInterface_0", AllBinaryLayer.jvm_implementsThreedInterface_0)

AllBinaryLayer.jvm_getType_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getType_0", AllBinaryLayer.jvm_getType_0)

AllBinaryLayer.jvm_getMultiPlayerType_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_getMultiPlayerType_0", AllBinaryLayer.jvm_getMultiPlayerType_0)

AllBinaryLayer.jvm_toStringAppend_1 <- function(this, stringBuffer) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        positionStrings <- PositionStrings.jm_getInstance_0()
        commonLabels <- CommonLabels.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COLON"))
        JR.send(stringBuffer, "jm_append_1", AllBinaryLayer.jstatic_TYPE())
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getType_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "X_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getXP_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Y_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getYP_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Z_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getZP_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getWidth_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getHeight_0"))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_toStringAppend_1", AllBinaryLayer.jvm_toStringAppend_1)

AllBinaryLayer.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(this, "jm_toStringAppend_1", stringBuffer)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AllBinaryLayer.jclass, "jm_toString_0", AllBinaryLayer.jvm_toString_0)



