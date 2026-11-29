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

CollidableCompositeLayer.jclass <- JR.newClass("CollidableCompositeLayer", function() AllBinaryGameLayer.jclass, function() list(CollidableInterfaceCompositeInterface.jclass),
    list(collidableInferface = NULL), FALSE)
CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER <- NULL
CollidableCompositeLayer.jclinitDone <- FALSE
CollidableCompositeLayer.jclinit <- function() {
    if (!CollidableCompositeLayer.jclinitDone) {
        CollidableCompositeLayer.jclinitDone <<- TRUE
        CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER <- function() { CollidableCompositeLayer.jclinit(); CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER }
CollidableCompositeLayer.jsetstatic_NULL_COLLIDABLE_COMPOSITE_LAYER <- function(jvalue) { CollidableCompositeLayer.jclinit(); CollidableCompositeLayer.jcell_NULL_COLLIDABLE_COMPOSITE_LAYER <<- jvalue; invisible(jvalue) }

CollidableCompositeLayer.jfields <- function(this) {
    this$collidableInferface <- JR.send(CollidableNeverCollideBehaviorFactory.jm_getInstance_0(), "jm_createBehavior_0")
    invisible(NULL)
}

CollidableCompositeLayer.jinit_4 <- function(this, name, layerInfo, viewPosition, collidableBaseBehaviorFactory) {
        AllBinaryGameLayer.jinit_3(this, name, layerInfo, viewPosition)
        CollidableCompositeLayer.jfields(this)
        if (!JR.same(collidableBaseBehaviorFactory, CollidableNeverCollideBehaviorFactory.jm_getInstance_0())) {
            JR.send(this, "jm_setCollidableInferface_1", JR.send(collidableBaseBehaviorFactory, "jm_createBehavior_0"))
        }
    invisible(this)
}
CollidableCompositeLayer.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CollidableCompositeLayer.jclass); CollidableCompositeLayer.jinit_4(this, jp1, jp2, jp3, jp4); this }

CollidableCompositeLayer.jm_getNullInstance_0 <- function() {
        if (JR.same(CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            CollidableCompositeLayer.jsetstatic_NULL_COLLIDABLE_COMPOSITE_LAYER(CollidableCompositeLayer.jnew_4(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), RectangleFactory.jstatic_SINGLETON(), ViewPositionBase.jstatic_NULL_VIEW_POSITION(), CollidableNeverCollideBehaviorFactory.jm_getInstance_0()))
        }
        return(CollidableCompositeLayer.jstatic_NULL_COLLIDABLE_COMPOSITE_LAYER())
}

CollidableCompositeLayer.jvm_getArtificialIntelligenceInterface_0 <- function(this) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
        return(ArtificialIntelligence.jm_getInstance_0())
}
JR.defineMethod(CollidableCompositeLayer.jclass, "jm_getArtificialIntelligenceInterface_0", CollidableCompositeLayer.jvm_getArtificialIntelligenceInterface_0)

CollidableCompositeLayer.jvm_getCollidableInferface_0 <- function(this) {
        return(this$collidableInferface)
}
JR.defineMethod(CollidableCompositeLayer.jclass, "jm_getCollidableInferface_0", CollidableCompositeLayer.jvm_getCollidableInferface_0)

CollidableCompositeLayer.jvm_setCollidableInferface_1 <- function(this, collidableInferface) {
        this$collidableInferface <- collidableInferface
}
JR.defineMethod(CollidableCompositeLayer.jclass, "jm_setCollidableInferface_1", CollidableCompositeLayer.jvm_setCollidableInferface_1)

CollidableCompositeLayer.jvm_implmentsCollidableInterface_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(CollidableCompositeLayer.jclass, "jm_implmentsCollidableInterface_0", CollidableCompositeLayer.jvm_implmentsCollidableInterface_0)

CollidableCompositeLayer.jvm_toStringAppend_1 <- function(this, stringBuffer) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        JR.sendSuper(CollidableCompositeLayer.jclass, this, "jm_toStringAppend_1", stringBuffer)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getCollidableInferface_0")))
}
JR.defineMethod(CollidableCompositeLayer.jclass, "jm_toStringAppend_1", CollidableCompositeLayer.jvm_toStringAppend_1)

CollidableCompositeLayer.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(this, "jm_toStringAppend_1", stringBuffer)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(CollidableCompositeLayer.jclass, "jm_toString_0", CollidableCompositeLayer.jvm_toString_0)



