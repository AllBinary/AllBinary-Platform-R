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

ScrollOverAtEndAI.jclass <- JR.newClass("ScrollOverAtEndAI", function() BasicAI.jclass, function() list(),
    list(), FALSE)
ScrollOverAtEndAI.jclinitDone <- FALSE
ScrollOverAtEndAI.jclinit <- function() {
    if (!ScrollOverAtEndAI.jclinitDone) {
        ScrollOverAtEndAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollOverAtEndAI.jfields <- function(this) {
    invisible(NULL)
}

ScrollOverAtEndAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        ScrollOverAtEndAI.jfields(this)
    invisible(this)
}
ScrollOverAtEndAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ScrollOverAtEndAI.jclass); ScrollOverAtEndAI.jinit_2(this, jp1, jp2); this }

ScrollOverAtEndAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        x <- JR.send(ownerLayerInterface, "jm_getXP_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        width <- JR.send(ownerLayerInterface, "jm_getWidth_0")
        height <- JR.send(ownerLayerInterface, "jm_getHeight_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (x > JR.send(displayInfo, "jm_getLastWidth_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", 0, y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y > JR.send(displayInfo, "jm_getLastHeight_0")) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, 0, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (x < JR.i32(-width)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - width), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y < JR.i32(-height)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - height), JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
}
JR.defineMethod(ScrollOverAtEndAI.jclass, "jm_processAI_1", ScrollOverAtEndAI.jvm_processAI_1)



