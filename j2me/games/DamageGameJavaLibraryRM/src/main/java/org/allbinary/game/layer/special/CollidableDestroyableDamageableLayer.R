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
# package org.allbinary.game.layer.special

CollidableDestroyableDamageableLayer.jclass <- JR.newClass("CollidableDestroyableDamageableLayer", function() CollidableCompositeLayer.jclass, function() list(DestroyableInterface.jclass, DamageableInterface.jclass, PickupCompositeInterface.jclass, SpecialGameInputInterface.jclass),
    list(groupInterface = NULL, readyForExplosion = FALSE, initWidth = 0, initHeight = 0, initX = 0, initY = 0, initZ = 0, partInterfaceArrayP = NULL, pickupBehavior = NULL, allBinaryGameLayerManagerP = NULL, isDraggable = FALSE, isDragged = FALSE, isDropped = FALSE), FALSE)
CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER <- NULL
CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION <- NULL
CollidableDestroyableDamageableLayer.jclinitDone <- FALSE
CollidableDestroyableDamageableLayer.jclinit <- function() {
    if (!CollidableDestroyableDamageableLayer.jclinitDone) {
        CollidableDestroyableDamageableLayer.jclinitDone <<- TRUE
        CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
        CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION <<- "ReadyForExplosion: "
    }
    invisible(NULL)
}
CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER <- function() { CollidableDestroyableDamageableLayer.jclinit(); CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER }
CollidableDestroyableDamageableLayer.jsetstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER <- function(jvalue) { CollidableDestroyableDamageableLayer.jclinit(); CollidableDestroyableDamageableLayer.jcell_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER <<- jvalue; invisible(jvalue) }
CollidableDestroyableDamageableLayer.jstatic_READYFOREXPLOSION <- function() { CollidableDestroyableDamageableLayer.jclinit(); CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION }
CollidableDestroyableDamageableLayer.jsetstatic_READYFOREXPLOSION <- function(jvalue) { CollidableDestroyableDamageableLayer.jclinit(); CollidableDestroyableDamageableLayer.jcell_READYFOREXPLOSION <<- jvalue; invisible(jvalue) }

CollidableDestroyableDamageableLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$partInterfaceArrayP <- PartInterfaceUtil.jm_getZeroArray_0()
    invisible(NULL)
    this$allBinaryGameLayerManagerP <- AllBinaryGameLayerManager.jm_getNullInstance_0()
    this$isDraggable <- FALSE
    this$isDragged <- FALSE
    this$isDropped <- FALSE
    invisible(NULL)
}

CollidableDestroyableDamageableLayer.jinit_4 <- function(this, groupInterface, name, layerInfo, viewPosition) {
        CollidableCompositeLayer.jinit_4(this, name, layerInfo, viewPosition, CollidableNeverCollideBehaviorFactory.jm_getInstance_0())
        CollidableDestroyableDamageableLayer.jfields(this)
        this$initWidth <- JR.send(layerInfo, "jm_getWidth_0")
        this$initHeight <- JR.send(layerInfo, "jm_getHeight_0")
        this$groupInterface <- groupInterface
        this$pickupBehavior <- PickupBehavior.jm_getNullInstance_0()
    invisible(this)
}
CollidableDestroyableDamageableLayer.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CollidableDestroyableDamageableLayer.jclass); CollidableDestroyableDamageableLayer.jinit_4(this, jp1, jp2, jp3, jp4); this }

CollidableDestroyableDamageableLayer.jm_getNullInstance_0 <- function() {
        if (JR.same(CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            CollidableDestroyableDamageableLayer.jsetstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(CollidableDestroyableDamageableLayer.jnew_4(JR.get(BasicGroupFactory.jm_getInstance_0(), "NONE_ARRAY"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), RectangleFactory.jstatic_SINGLETON(), ViewPositionBase.jstatic_NULL_VIEW_POSITION()))
        }
        return(CollidableDestroyableDamageableLayer.jstatic_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER())
}

CollidableDestroyableDamageableLayer.jvm_initPosition_0 <- function(this) {
        JR.send(this, "jm_setPosition_3", this$initX, this$initY, this$initZ)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_initPosition_0", CollidableDestroyableDamageableLayer.jvm_initPosition_0)

CollidableDestroyableDamageableLayer.jvm_initPositionXYZ_3 <- function(this, x, y, z) {
        this$initX <- x
        this$initY <- y
        this$initZ <- z
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_initPositionXYZ_3", CollidableDestroyableDamageableLayer.jvm_initPositionXYZ_3)

CollidableDestroyableDamageableLayer.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(CollidableDestroyableDamageableLayer.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_paint_1", CollidableDestroyableDamageableLayer.jvm_paint_1)

CollidableDestroyableDamageableLayer.jvm_damage_2 <- function(this, damage, damageType) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_damage_2", CollidableDestroyableDamageableLayer.jvm_damage_2)

CollidableDestroyableDamageableLayer.jvm_getDamage_1 <- function(this, damageType) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getDamage_1", CollidableDestroyableDamageableLayer.jvm_getDamage_1)

CollidableDestroyableDamageableLayer.jvm_isDestroyed_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_isDestroyed_0", CollidableDestroyableDamageableLayer.jvm_isDestroyed_0)

CollidableDestroyableDamageableLayer.jvm_getGroupInterface_0 <- function(this) {
        return(this$groupInterface)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getGroupInterface_0", CollidableDestroyableDamageableLayer.jvm_getGroupInterface_0)

CollidableDestroyableDamageableLayer.jvm_setGroupInterface_1 <- function(this, teamInterface) {
        this$groupInterface <- teamInterface
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_setGroupInterface_1", CollidableDestroyableDamageableLayer.jvm_setGroupInterface_1)

CollidableDestroyableDamageableLayer.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        this$allBinaryGameLayerManagerP <- allBinaryGameLayerManager
        if (is.null(this$allBinaryGameLayerManagerP)) {
            JR.throw(RuntimeException.jnew_0())
        }
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_setAllBinaryGameLayerManager_1", CollidableDestroyableDamageableLayer.jvm_setAllBinaryGameLayerManager_1)

CollidableDestroyableDamageableLayer.jvm_isReadyForExplosion_0 <- function(this) {
        return(this$readyForExplosion)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_isReadyForExplosion_0", CollidableDestroyableDamageableLayer.jvm_isReadyForExplosion_0)

CollidableDestroyableDamageableLayer.jvm_setReadyForExplosion_1 <- function(this, isReadyForExplosion) {
        this$readyForExplosion <- isReadyForExplosion
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_setReadyForExplosion_1", CollidableDestroyableDamageableLayer.jvm_setReadyForExplosion_1)

CollidableDestroyableDamageableLayer.jvm_getInitWidth_0 <- function(this) {
        return(this$initWidth)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getInitWidth_0", CollidableDestroyableDamageableLayer.jvm_getInitWidth_0)

CollidableDestroyableDamageableLayer.jvm_getInitHeight_0 <- function(this) {
        return(this$initHeight)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getInitHeight_0", CollidableDestroyableDamageableLayer.jvm_getInitHeight_0)

CollidableDestroyableDamageableLayer.jvm_getInitX_0 <- function(this) {
        return(this$initX)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getInitX_0", CollidableDestroyableDamageableLayer.jvm_getInitX_0)

CollidableDestroyableDamageableLayer.jvm_getInitY_0 <- function(this) {
        return(this$initY)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getInitY_0", CollidableDestroyableDamageableLayer.jvm_getInitY_0)

CollidableDestroyableDamageableLayer.jvm_up_0 <- function(this) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_up_0", CollidableDestroyableDamageableLayer.jvm_up_0)

CollidableDestroyableDamageableLayer.jvm_down_0 <- function(this) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_down_0", CollidableDestroyableDamageableLayer.jvm_down_0)

CollidableDestroyableDamageableLayer.jvm_right_0 <- function(this) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_right_0", CollidableDestroyableDamageableLayer.jvm_right_0)

CollidableDestroyableDamageableLayer.jvm_left_0 <- function(this) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_left_0", CollidableDestroyableDamageableLayer.jvm_left_0)

CollidableDestroyableDamageableLayer.jvm_strafeLeft_0 <- function(this) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_strafeLeft_0", CollidableDestroyableDamageableLayer.jvm_strafeLeft_0)

CollidableDestroyableDamageableLayer.jvm_strafeRight_0 <- function(this) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_strafeRight_0", CollidableDestroyableDamageableLayer.jvm_strafeRight_0)

CollidableDestroyableDamageableLayer.jvm_fire_2 <- function(this, layerManager, gameKeyEvent) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_fire_2", CollidableDestroyableDamageableLayer.jvm_fire_2)

CollidableDestroyableDamageableLayer.jvm_special1_2 <- function(this, layerManager, gameKeyEvent) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_special1_2", CollidableDestroyableDamageableLayer.jvm_special1_2)

CollidableDestroyableDamageableLayer.jvm_special2_2 <- function(this, layerManager, gameKeyEvent) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_special2_2", CollidableDestroyableDamageableLayer.jvm_special2_2)

CollidableDestroyableDamageableLayer.jvm_special3_2 <- function(this, layerManager, gameKeyEvent) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_special3_2", CollidableDestroyableDamageableLayer.jvm_special3_2)

CollidableDestroyableDamageableLayer.jvm_special4_2 <- function(this, layerManager, gameKeyEvent) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_special4_2", CollidableDestroyableDamageableLayer.jvm_special4_2)

CollidableDestroyableDamageableLayer.jvm_special5_2 <- function(this, layerManager, gameKeyEvent) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_special5_2", CollidableDestroyableDamageableLayer.jvm_special5_2)

CollidableDestroyableDamageableLayer.jvm_upAnalog_1 <- function(this, yAnalogValue) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_upAnalog_1", CollidableDestroyableDamageableLayer.jvm_upAnalog_1)

CollidableDestroyableDamageableLayer.jvm_downAnalog_1 <- function(this, yAnalogValue) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_downAnalog_1", CollidableDestroyableDamageableLayer.jvm_downAnalog_1)

CollidableDestroyableDamageableLayer.jvm_rightAnalog_1 <- function(this, xAnalogValue) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_rightAnalog_1", CollidableDestroyableDamageableLayer.jvm_rightAnalog_1)

CollidableDestroyableDamageableLayer.jvm_leftAnalog_1 <- function(this, xAnalogValue) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_leftAnalog_1", CollidableDestroyableDamageableLayer.jvm_leftAnalog_1)

CollidableDestroyableDamageableLayer.jvm_rightTrigger_3 <- function(this, layerManager, gameKeyEvent, xAnalogValue) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_rightTrigger_3", CollidableDestroyableDamageableLayer.jvm_rightTrigger_3)

CollidableDestroyableDamageableLayer.jvm_leftTrigger_3 <- function(this, layerManager, gameKeyEvent, xAnalogValue) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_leftTrigger_3", CollidableDestroyableDamageableLayer.jvm_leftTrigger_3)

CollidableDestroyableDamageableLayer.jvm_onDestroyed_1 <- function(this, destroyedEvent) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_onDestroyed_1", CollidableDestroyableDamageableLayer.jvm_onDestroyed_1)

CollidableDestroyableDamageableLayer.jvm_getPickupBehavior_0 <- function(this) {
        return(this$pickupBehavior)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getPickupBehavior_0", CollidableDestroyableDamageableLayer.jvm_getPickupBehavior_0)

CollidableDestroyableDamageableLayer.jvm_setPickupBehavior_1 <- function(this, pickupBehavior) {
        this$pickupBehavior <- pickupBehavior
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_setPickupBehavior_1", CollidableDestroyableDamageableLayer.jvm_setPickupBehavior_1)

CollidableDestroyableDamageableLayer.jvm_addPart_1 <- function(this, pickedUpLayerInterfaceFactoryInterface) {
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_addPart_1", CollidableDestroyableDamageableLayer.jvm_addPart_1)

CollidableDestroyableDamageableLayer.jvm_setPartInterfaceArray_1 <- function(this, partInterfaceArray) {
        this$partInterfaceArrayP <- partInterfaceArray
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_setPartInterfaceArray_1", CollidableDestroyableDamageableLayer.jvm_setPartInterfaceArray_1)

CollidableDestroyableDamageableLayer.jvm_getPartInterfaceArray_0 <- function(this) {
        return(this$partInterfaceArrayP)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_getPartInterfaceArray_0", CollidableDestroyableDamageableLayer.jvm_getPartInterfaceArray_0)

CollidableDestroyableDamageableLayer.jvm_toStringAppend_1 <- function(this, stringBuffer) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        positionStrings <- PositionStrings.jm_getInstance_0()
        JR.sendSuper(CollidableDestroyableDamageableLayer.jclass, this, "jm_toStringAppend_1", stringBuffer)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        groupInterfaceArray <- JR.send(this, "jm_getGroupInterface_0")
        size <- JR.alength(groupInterfaceArray)
        {
            index <- 0
            while (index < size) {
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.aget(groupInterfaceArray, index)))
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA"))
                index <- JR.i32(index + 1)
            }
        }
        pickupBehavior <- JR.send(this, "jm_getPickupBehavior_0")
        if (!is.null(pickupBehavior)) {
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
            JR.send(stringBuffer, "jm_append_1", JR.toString(pickupBehavior))
        }
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", CollidableDestroyableDamageableLayer.jstatic_READYFOREXPLOSION())
        JR.send(stringBuffer, "jm_appendboolean_1", this$readyForExplosion)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonStrings, "INIT"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "X_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", this$initX)
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Y_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", this$initX)
        JR.send(stringBuffer, "jm_append_1", JR.get(positionStrings, "Z_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", this$initZ)
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_toStringAppend_1", CollidableDestroyableDamageableLayer.jvm_toStringAppend_1)

CollidableDestroyableDamageableLayer.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(this, "jm_toStringAppend_1", stringBuffer)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(CollidableDestroyableDamageableLayer.jclass, "jm_toString_0", CollidableDestroyableDamageableLayer.jvm_toString_0)



