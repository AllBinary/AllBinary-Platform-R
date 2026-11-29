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

ScrollOverImmediateAI.jclass <- JR.newClass("ScrollOverImmediateAI", function() BasicAI.jclass, function() list(),
    list(), FALSE)
ScrollOverImmediateAI.jclinitDone <- FALSE
ScrollOverImmediateAI.jclinit <- function() {
    if (!ScrollOverImmediateAI.jclinitDone) {
        ScrollOverImmediateAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollOverImmediateAI.jfields <- function(this) {
    invisible(NULL)
}

ScrollOverImmediateAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        ScrollOverImmediateAI.jfields(this)
    invisible(this)
}
ScrollOverImmediateAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ScrollOverImmediateAI.jclass); ScrollOverImmediateAI.jinit_2(this, jp1, jp2); this }

ScrollOverImmediateAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        x <- JR.send(ownerLayerInterface, "jm_getXP_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        x2 <- JR.send(ownerLayerInterface, "jm_getX2_0")
        y2 <- JR.send(ownerLayerInterface, "jm_getY2_0")
        width <- JR.send(ownerLayerInterface, "jm_getWidth_0")
        height <- JR.send(ownerLayerInterface, "jm_getHeight_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (x2 > JR.send(displayInfo, "jm_getLastWidth_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", 0, y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y2 > JR.send(displayInfo, "jm_getLastHeight_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, 0, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (x < 0) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - width), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y < 0) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - height), JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
}
JR.defineMethod(ScrollOverImmediateAI.jclass, "jm_processAI_1", ScrollOverImmediateAI.jvm_processAI_1)



