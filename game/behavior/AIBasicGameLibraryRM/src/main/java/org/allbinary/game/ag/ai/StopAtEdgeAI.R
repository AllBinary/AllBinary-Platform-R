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
# package org.allbinary.game.ag.ai

StopAtEdgeAI.jclass <- JR.newClass("StopAtEdgeAI", function() BasicAI.jclass, function() list(),
    list(), FALSE)
StopAtEdgeAI.jclinitDone <- FALSE
StopAtEdgeAI.jclinit <- function() {
    if (!StopAtEdgeAI.jclinitDone) {
        StopAtEdgeAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StopAtEdgeAI.jfields <- function(this) {
    invisible(NULL)
}

StopAtEdgeAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        StopAtEdgeAI.jfields(this)
    invisible(this)
}
StopAtEdgeAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StopAtEdgeAI.jclass); StopAtEdgeAI.jinit_2(this, jp1, jp2); this }

StopAtEdgeAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        velocityInterfaceCompositeInterface <- (ownerLayerInterface)
        velocityProperties <- JR.send(velocityInterfaceCompositeInterface, "jm_getVelocityProperties_0")
        x <- JR.send(ownerLayerInterface, "jm_getXP_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        x2 <- JR.send(ownerLayerInterface, "jm_getX2_0")
        y2 <- JR.send(ownerLayerInterface, "jm_getY2_0")
        width <- JR.send(ownerLayerInterface, "jm_getWidth_0")
        height <- JR.send(ownerLayerInterface, "jm_getHeight_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (JR.i32(x2 + JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaled_0")) > JR.send(displayInfo, "jm_getLastWidth_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - width), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
            JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_setint_1", 0)
        }
        if (JR.i32(y2 + JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getScaled_0")) > JR.send(displayInfo, "jm_getLastHeight_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - height), JR.send(ownerLayerInterface, "jm_getZP_0"))
            JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_setint_1", 0)
        }
        if (JR.i32(x + JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaled_0")) < 0) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", 0, y, JR.send(ownerLayerInterface, "jm_getZP_0"))
            JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_setint_1", 0)
        }
        if (JR.i32(y + JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getScaled_0")) < 0) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, 0, JR.send(ownerLayerInterface, "jm_getZP_0"))
            JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_setint_1", 0)
        }
}
JR.defineMethod(StopAtEdgeAI.jclass, "jm_processAI_1", StopAtEdgeAI.jvm_processAI_1)



