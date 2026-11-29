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

ScrollOverAtHalfAI.jclass <- JR.newClass("ScrollOverAtHalfAI", function() BasicAI.jclass, function() list(),
    list(), FALSE)
ScrollOverAtHalfAI.jclinitDone <- FALSE
ScrollOverAtHalfAI.jclinit <- function() {
    if (!ScrollOverAtHalfAI.jclinitDone) {
        ScrollOverAtHalfAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScrollOverAtHalfAI.jfields <- function(this) {
    invisible(NULL)
}

ScrollOverAtHalfAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        ScrollOverAtHalfAI.jfields(this)
    invisible(this)
}
ScrollOverAtHalfAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ScrollOverAtHalfAI.jclass); ScrollOverAtHalfAI.jinit_2(this, jp1, jp2); this }

ScrollOverAtHalfAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        ownerLayerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        x <- JR.send(ownerLayerInterface, "jm_getXP_0")
        y <- JR.send(ownerLayerInterface, "jm_getYP_0")
        halfWidth <- JR.send(ownerLayerInterface, "jm_getHalfWidth_0")
        halfHeight <- JR.send(ownerLayerInterface, "jm_getHalfHeight_0")
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        if (x > JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - halfWidth)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", JR.i32(halfWidth + 1), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y > JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - halfHeight)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.i32(halfHeight + 1), JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (x < JR.i32(-halfWidth)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - halfWidth), y, JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
        if (y < JR.i32(-halfHeight)) {
            JR.send(ownerLayerInterface, "jm_setPosition_3", x, JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - halfHeight), JR.send(ownerLayerInterface, "jm_getZP_0"))
        }
}
JR.defineMethod(ScrollOverAtHalfAI.jclass, "jm_processAI_1", ScrollOverAtHalfAI.jvm_processAI_1)



