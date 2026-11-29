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
# package org.allbinary.game.layer.pickup

PickupBehavior.jclass <- JR.newClass("PickupBehavior", function() JObject.jclass, function() list(PickupBehaviorInterface.jclass),
    list(logUtil = NULL, countedIndex = 0, ownerLayerInterface = NULL), FALSE)
PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR <- NULL
PickupBehavior.jclinitDone <- FALSE
PickupBehavior.jclinit <- function() {
    if (!PickupBehavior.jclinitDone) {
        PickupBehavior.jclinitDone <<- TRUE
        PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR <- function() { PickupBehavior.jclinit(); PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR }
PickupBehavior.jsetstatic_NULL_PICKUP_BEHAVIOR <- function(jvalue) { PickupBehavior.jclinit(); PickupBehavior.jcell_NULL_PICKUP_BEHAVIOR <<- jvalue; invisible(jvalue) }

PickupBehavior.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PickupBehavior.jinit_2 <- function(this, ownerLayerInterface, countedIndex) {
    JObject.jinit_0(this)
    PickupBehavior.jfields(this)
        this$ownerLayerInterface <- ownerLayerInterface
        this$countedIndex <- countedIndex
    invisible(this)
}
PickupBehavior.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PickupBehavior.jclass); PickupBehavior.jinit_2(this, jp1, jp2); this }

PickupBehavior.jm_getNullInstance_0 <- function() {
        if (JR.same(PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            PickupBehavior.jsetstatic_NULL_PICKUP_BEHAVIOR(PickupBehavior.jnew_2(CollidableCompositeLayer.jm_getNullInstance_0(), 0))
        }
        return(PickupBehavior.jstatic_NULL_PICKUP_BEHAVIOR())
}

PickupBehavior.jvm_doPickup_1 <- function(this, pickupProcessorInterface) {
        jcaught1 <- tryCatch({
            healthInterfaceCompositeInterface <- this$ownerLayerInterface
            if (JR.send(JR.send(healthInterfaceCompositeInterface, "jm_getHealthInterface_0"), "jm_isAlive_0")) {
                JR.send(pickupProcessorInterface, "jm_process_1", this$ownerLayerInterface)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "doPickup", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PickupBehavior.jclass, "jm_doPickup_1", PickupBehavior.jvm_doPickup_1)

PickupBehavior.jvm_doPickupLayer_1 <- function(this, pickupLayerInterface) {
        jcaught1 <- tryCatch({
            pickedUpLayerInterfaceFactoryInterface <- JR.send(pickupLayerInterface, "jm_getPickedUpLayerInterfaceFactoryInterface_0")
            pickedUpLayerType <- JR.send(pickedUpLayerInterfaceFactoryInterface, "jm_getPickedUpLayerType_0")
            pickedUpLayerTypeFactory <- PickedUpLayerTypeFactory.jm_getInstance_0()
            if (JR.same(pickedUpLayerType, JR.get(pickedUpLayerTypeFactory, "BEAM")) || JR.same(pickedUpLayerType, JR.get(pickedUpLayerTypeFactory, "MINE")) || JR.same(pickedUpLayerType, JR.get(pickedUpLayerTypeFactory, "PROJECTILE")) || JR.same(pickedUpLayerType, JR.get(pickedUpLayerTypeFactory, "ENHANCEMENT"))) {
                JR.send(this, "jm_add_1", pickedUpLayerInterfaceFactoryInterface)
            } else if (JR.same(JR.send(pickedUpLayerInterfaceFactoryInterface, "jm_getPickedUpLayerType_0"), JR.get(pickedUpLayerTypeFactory, "PART"))) {
                collidableDestroyableDamageableLayer <- this$ownerLayerInterface
                JR.send(collidableDestroyableDamageableLayer, "jm_addPart_1", pickedUpLayerInterfaceFactoryInterface)
            } else if (JR.same(pickedUpLayerType, JR.get(pickedUpLayerTypeFactory, "NONE"))) {
                invisible(NULL)
            } else {
                pickupProcessorInterface <- pickedUpLayerInterfaceFactoryInterface
                JR.send(this, "jm_doPickup_1", pickupProcessorInterface)
            }
            JR.send(pickupLayerInterface, "jm_setPickedUp_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), this, "doPickup", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PickupBehavior.jclass, "jm_doPickupLayer_1", PickupBehavior.jvm_doPickupLayer_1)

PickupBehavior.jvm_add_1 <- function(this, countedPickedUpLayerInterfaceFactoryInterface) {
        partIndex <- JR.i32(JR.send(countedPickedUpLayerInterfaceFactoryInterface, "jm_getId_0") + this$countedIndex)
        JR.send(this, "jm_addAt_2", countedPickedUpLayerInterfaceFactoryInterface, partIndex)
}
JR.defineMethod(PickupBehavior.jclass, "jm_add_1", PickupBehavior.jvm_add_1)

PickupBehavior.jvm_addAt_2 <- function(this, countedPickedUpLayerInterfaceFactoryInterface, partIndex) {
        collidableDestroyableDamageableLayer <- this$ownerLayerInterface
        countedLayerInterfaceFactory <- JR.aget(JR.send(collidableDestroyableDamageableLayer, "jm_getPartInterfaceArray_0"), partIndex)
        JR.send(countedLayerInterfaceFactory, "jm_setTotal_1", JR.i32(JR.send(countedLayerInterfaceFactory, "jm_getTotal_0") + JR.send(countedPickedUpLayerInterfaceFactoryInterface, "jm_getTotal_0")))
}
JR.defineMethod(PickupBehavior.jclass, "jm_addAt_2", PickupBehavior.jvm_addAt_2)

PickupBehavior.jvm_getFirstAvailableCountedLayerInterfaceFactory_1 <- function(this, pickedUpLayerTypeArray) {
        collidableDestroyableDamageableLayer <- this$ownerLayerInterface
        partInterfaceArray <- JR.send(collidableDestroyableDamageableLayer, "jm_getPartInterfaceArray_0")
        size <- JR.alength(partInterfaceArray)
        nextCountedLayerInterfaceFactory <- NULL
        countedPickedUpLayerInterfaceFactory <- NULL
        {
            index <- this$countedIndex
            while (index < size) {
            nextCountedLayerInterfaceFactory <- JR.aget(JR.send(collidableDestroyableDamageableLayer, "jm_getPartInterfaceArray_0"), index)
            countedPickedUpLayerInterfaceFactory <- JR.send(nextCountedLayerInterfaceFactory, "jm_getCountedPickedUpLayerInterfaceFactory_0")
            {
                index2 <- JR.alength(pickedUpLayerTypeArray)
                while ({ jvalue <- JR.i32(index2 - 1); index2 <- jvalue; jvalue } >= 0) {
                if (JR.same(JR.send(countedPickedUpLayerInterfaceFactory, "jm_getPickedUpLayerType_0"), JR.aget(pickedUpLayerTypeArray, index2))) {
                    if (JR.send(nextCountedLayerInterfaceFactory, "jm_getTotal_0") > 0) {
                        return(nextCountedLayerInterfaceFactory)
                    }
                }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY())
}
JR.defineMethod(PickupBehavior.jclass, "jm_getFirstAvailableCountedLayerInterfaceFactory_1", PickupBehavior.jvm_getFirstAvailableCountedLayerInterfaceFactory_1)

PickupBehavior.jvm_getCountedLayerInterfaceFactoryForSlot_1 <- function(this, slotIndex) {
        currentSlot <- 0
        collidableDestroyableDamageableLayer <- this$ownerLayerInterface
        partInterfaceArray <- JR.send(collidableDestroyableDamageableLayer, "jm_getPartInterfaceArray_0")
        size <- JR.alength(partInterfaceArray)
        nextCountedLayerInterfaceFactory <- NULL
        {
            index <- this$countedIndex
            while (index < size) {
            nextCountedLayerInterfaceFactory <- JR.aget(JR.send(collidableDestroyableDamageableLayer, "jm_getPartInterfaceArray_0"), index)
            if (JR.send(nextCountedLayerInterfaceFactory, "jm_getTotal_0") > 0) {
                if (currentSlot == slotIndex) {
                    return(nextCountedLayerInterfaceFactory)
                } else {
                    currentSlot <- JR.i32(currentSlot + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY())
}
JR.defineMethod(PickupBehavior.jclass, "jm_getCountedLayerInterfaceFactoryForSlot_1", PickupBehavior.jvm_getCountedLayerInterfaceFactoryForSlot_1)

PickupBehavior.jvm_getCountedIndex_0 <- function(this) {
        return(this$countedIndex)
}
JR.defineMethod(PickupBehavior.jclass, "jm_getCountedIndex_0", PickupBehavior.jvm_getCountedIndex_0)



