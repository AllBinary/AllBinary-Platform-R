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
# package org.allbinary.game.combat.destroy.event

DestroyedEvent.jclass <- JR.newClass("DestroyedEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(allBinaryGameCanvas = NULL, allBinaryLayerInterface = NULL), FALSE)
DestroyedEvent.jclinitDone <- FALSE
DestroyedEvent.jclinit <- function() {
    if (!DestroyedEvent.jclinitDone) {
        DestroyedEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DestroyedEvent.jfields <- function(this) {
    this$allBinaryGameCanvas <- NullGameCanvas.jm_getInstance_0()
    this$allBinaryLayerInterface <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    invisible(NULL)
}

DestroyedEvent.jinit_1 <- function(this, combatGameCanvas) {
        AllBinaryEventObject.jinit_1(this, DestroyedEventHandler.jm_getInstance_0())
        DestroyedEvent.jfields(this)
        JR.send(this, "jm_setAllBinaryGameCanvas_1", combatGameCanvas)
    invisible(this)
}
DestroyedEvent.jnew_1 <- function(jp1) { this <- JR.newObject(DestroyedEvent.jclass); DestroyedEvent.jinit_1(this, jp1); this }

DestroyedEvent.jvm_getAllBinaryGameCanvas_0 <- function(this) {
        return(this$allBinaryGameCanvas)
}
JR.defineMethod(DestroyedEvent.jclass, "jm_getAllBinaryGameCanvas_0", DestroyedEvent.jvm_getAllBinaryGameCanvas_0)

DestroyedEvent.jvm_getLayerInterface_0 <- function(this) {
        return(this$allBinaryLayerInterface)
}
JR.defineMethod(DestroyedEvent.jclass, "jm_getLayerInterface_0", DestroyedEvent.jvm_getLayerInterface_0)

DestroyedEvent.jvm_setAllBinaryGameCanvas_1 <- function(this, allBinaryGameCanvas) {
        this$allBinaryGameCanvas <- allBinaryGameCanvas
}
JR.defineMethod(DestroyedEvent.jclass, "jm_setAllBinaryGameCanvas_1", DestroyedEvent.jvm_setAllBinaryGameCanvas_1)

DestroyedEvent.jvm_setLayerInterfaceForCircularStaticPool_1 <- function(this, allBinaryLayerInterface) {
        this$allBinaryLayerInterface <- allBinaryLayerInterface
}
JR.defineMethod(DestroyedEvent.jclass, "jm_setLayerInterfaceForCircularStaticPool_1", DestroyedEvent.jvm_setLayerInterfaceForCircularStaticPool_1)

DestroyedEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "DestroyedEvent: \n")
        JR.send(stringBuffer, "jm_append_1", "AllBinaryLayerInterface: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$allBinaryLayerInterface))
        JR.send(stringBuffer, "jm_append_1", "\nAllBinaryGameCanvas: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getAllBinaryGameCanvas_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(DestroyedEvent.jclass, "jm_toString_0", DestroyedEvent.jvm_toString_0)



