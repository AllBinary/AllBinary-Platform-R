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
# package org.allbinary.game.part

CountedLayerInterfaceFactoryPart.jclass <- JR.newClass("CountedLayerInterfaceFactoryPart", function() JObject.jclass, function() list(PartInterface.jclass, UpdateMyFontInterface.jclass),
    list(updateMyFontProcessor = NULL, myFontProcessor = NULL, animationInterface = NULL, total = 0, totalString = NULL, xOffset = 0, countedPickedUpLayerInterfaceFactory = NULL, primitiveLongUtil = NULL), FALSE)
CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY <- NULL
CountedLayerInterfaceFactoryPart.jclinitDone <- FALSE
CountedLayerInterfaceFactoryPart.jclinit <- function() {
    if (!CountedLayerInterfaceFactoryPart.jclinitDone) {
        CountedLayerInterfaceFactoryPart.jclinitDone <<- TRUE
        CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY <<- CountedLayerInterfaceFactoryPart.jnew_2(0, CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY())
    }
    invisible(NULL)
}
CountedLayerInterfaceFactoryPart.jstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY <- function() { CountedLayerInterfaceFactoryPart.jclinit(); CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY }
CountedLayerInterfaceFactoryPart.jsetstatic_NULL_COUNTED_LAYER_INTERFACE_FACTORY <- function(jvalue) { CountedLayerInterfaceFactoryPart.jclinit(); CountedLayerInterfaceFactoryPart.jcell_NULL_COUNTED_LAYER_INTERFACE_FACTORY <<- jvalue; invisible(jvalue) }

CountedLayerInterfaceFactoryPart.jfields <- function(this) {
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    this$animationInterface <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    invisible(NULL)
    this$totalString <- JR.get(NullUtil.jm_getInstance_0(), "NULL_CHAR_ARRAY")
    invisible(NULL)
    this$countedPickedUpLayerInterfaceFactory <- CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()
    invisible(NULL)
    invisible(NULL)
}

CountedLayerInterfaceFactoryPart.jinit_2 <- function(this, total, countedPickedUpLayerInterfaceFactory) {
    JObject.jinit_0(this)
    CountedLayerInterfaceFactoryPart.jfields(this)
        this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(1000)
        JR.send(this, "jm_init_2", total, countedPickedUpLayerInterfaceFactory)
    invisible(this)
}
CountedLayerInterfaceFactoryPart.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CountedLayerInterfaceFactoryPart.jclass); CountedLayerInterfaceFactoryPart.jinit_2(this, jp1, jp2); this }

CountedLayerInterfaceFactoryPart.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        JR.send(this, "jm_setXOffset_1", JR.i32(JR.send(font, "jm_charsWidth_3", this$totalString, 0, JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0")) + (JR.shr(JR.send(font, "jm_getSize_0"), 1))))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_updateMeasurement_1", CountedLayerInterfaceFactoryPart.jvm_updateMeasurement_1)

CountedLayerInterfaceFactoryPart.jvm_init_2 <- function(this, total, countedPickedUpLayerInterfaceFactory) {
        JR.send(this, "jm_setCountedPickedUpLayerInterfaceFactory_1", countedPickedUpLayerInterfaceFactory)
        this$total <- total
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_init_2", CountedLayerInterfaceFactoryPart.jvm_init_2)

CountedLayerInterfaceFactoryPart.jvm_getInstance_4 <- function(this, hashtable, x, y, z) {
        if (this$total > 0) {
            JR.send(this, "jm_setTotal_1", JR.i32(this$total - 1))
            return(JR.send(JR.send(this, "jm_getCountedPickedUpLayerInterfaceFactory_0"), "jm_getNextInstance_4", hashtable, x, y, z))
        } else {
            JR.throw(Exception.jnew_1("No more left. Could use a listener to automatically remove"))
        }
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_getInstance_4", CountedLayerInterfaceFactoryPart.jvm_getInstance_4)

CountedLayerInterfaceFactoryPart.jvm_getTotal_0 <- function(this) {
        return(this$total)
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_getTotal_0", CountedLayerInterfaceFactoryPart.jvm_getTotal_0)

CountedLayerInterfaceFactoryPart.jvm_setTotal_1 <- function(this, total) {
        this$total <- total
        this$totalString <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", total)
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_setTotal_1", CountedLayerInterfaceFactoryPart.jvm_setTotal_1)

CountedLayerInterfaceFactoryPart.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_paint_1", CountedLayerInterfaceFactoryPart.jvm_paint_1)

CountedLayerInterfaceFactoryPart.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_paintThreed_1", CountedLayerInterfaceFactoryPart.jvm_paintThreed_1)

CountedLayerInterfaceFactoryPart.jvm_getAnimationInterface_0 <- function(this) {
        return(this$animationInterface)
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_getAnimationInterface_0", CountedLayerInterfaceFactoryPart.jvm_getAnimationInterface_0)

CountedLayerInterfaceFactoryPart.jvm_setAnimationInterface_1 <- function(this, animationInterface) {
        this$animationInterface <- animationInterface
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_setAnimationInterface_1", CountedLayerInterfaceFactoryPart.jvm_setAnimationInterface_1)

CountedLayerInterfaceFactoryPart.jvm_getXOffset_0 <- function(this) {
        return(this$xOffset)
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_getXOffset_0", CountedLayerInterfaceFactoryPart.jvm_getXOffset_0)

CountedLayerInterfaceFactoryPart.jvm_setXOffset_1 <- function(this, totalStringWidth) {
        this$xOffset <- totalStringWidth
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_setXOffset_1", CountedLayerInterfaceFactoryPart.jvm_setXOffset_1)

CountedLayerInterfaceFactoryPart.jvm_getTotalString_0 <- function(this) {
        return(this$totalString)
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_getTotalString_0", CountedLayerInterfaceFactoryPart.jvm_getTotalString_0)

CountedLayerInterfaceFactoryPart.jvm_getCountedPickedUpLayerInterfaceFactory_0 <- function(this) {
        return(this$countedPickedUpLayerInterfaceFactory)
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_getCountedPickedUpLayerInterfaceFactory_0", CountedLayerInterfaceFactoryPart.jvm_getCountedPickedUpLayerInterfaceFactory_0)

CountedLayerInterfaceFactoryPart.jvm_setCountedPickedUpLayerInterfaceFactory_1 <- function(this, countedPickedUpLayerInterfaceFactory) {
        this$countedPickedUpLayerInterfaceFactory <- countedPickedUpLayerInterfaceFactory
}
JR.defineMethod(CountedLayerInterfaceFactoryPart.jclass, "jm_setCountedPickedUpLayerInterfaceFactory_1", CountedLayerInterfaceFactoryPart.jvm_setCountedPickedUpLayerInterfaceFactory_1)



