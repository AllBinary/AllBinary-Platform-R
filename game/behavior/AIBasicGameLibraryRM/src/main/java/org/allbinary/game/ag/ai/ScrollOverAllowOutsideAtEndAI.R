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

ScrollOverAllowOutsideAtEndAI.jclass <- JR.newClass("ScrollOverAllowOutsideAtEndAI", function() BasicAI.jclass, function() list(),
    list(), FALSE)
ScrollOverAllowOutsideAtEndAI.jclinitDone <- FALSE
ScrollOverAllowOutsideAtEndAI.jclinit <- function() {
    if (!ScrollOverAllowOutsideAtEndAI.jclinitDone) {
        ScrollOverAllowOutsideAtEndAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollOverAllowOutsideAtEndAI.jfields <- function(this) {
    invisible(NULL)
}

ScrollOverAllowOutsideAtEndAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        ScrollOverAllowOutsideAtEndAI.jfields(this)
    invisible(this)
}
ScrollOverAllowOutsideAtEndAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ScrollOverAllowOutsideAtEndAI.jclass); ScrollOverAllowOutsideAtEndAI.jinit_2(this, jp1, jp2); this }

ScrollOverAllowOutsideAtEndAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        x <- JR.send(ownerLayerInterface, "jm_getXP_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        width <- JR.send(ownerLayerInterface, "jm_getWidth_0")
        height <- JR.send(ownerLayerInterface, "jm_getHeight_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (x > JR.send(displayInfo, "jm_getLastWidth_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", JR.i32(-width), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y > JR.send(displayInfo, "jm_getLastHeight_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.i32(-height), JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (x < JR.i32(-width)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") + width), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y < JR.i32(-height)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") + height), JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
}
JR.defineMethod(ScrollOverAllowOutsideAtEndAI.jclass, "jm_processAI_1", ScrollOverAllowOutsideAtEndAI.jvm_processAI_1)



