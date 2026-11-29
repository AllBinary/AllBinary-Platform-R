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
# package org.allbinary.game.ag.ai.scroller

RandomPatrolAI.jclass <- JR.newClass("RandomPatrolAI", function() BasePatrolAI.jclass, function() list(),
    list(changedDirection = FALSE), FALSE)
RandomPatrolAI.jclinitDone <- FALSE
RandomPatrolAI.jclinit <- function() {
    if (!RandomPatrolAI.jclinitDone) {
        RandomPatrolAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RandomPatrolAI.jfields <- function(this) {
    this$changedDirection <- TRUE
    invisible(NULL)
}

RandomPatrolAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        BasePatrolAI.jinit_3(this, hashtable, ownerLayerInterface, gameInput)
        RandomPatrolAI.jfields(this)
        JR.send(this, "jm_updateRandomDistance_0")
    invisible(this)
}
RandomPatrolAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(RandomPatrolAI.jclass); RandomPatrolAI.jinit_3(this, jp1, jp2, jp3); this }

RandomPatrolAI.jvm_updateRandomDistance_0 <- function(this) {
        this$currentDistance <- JR.send(MyRandomFactory.jm_getInstance_0(), "jm_getAbsoluteNextInt_1", JR.send(this$maxDistance, "jm_intValue_0"))
}
JR.defineMethod(RandomPatrolAI.jclass, "jm_updateRandomDistance_0", RandomPatrolAI.jvm_updateRandomDistance_0)

RandomPatrolAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        JR.sendSuper(RandomPatrolAI.jclass, this, "jm_update_0")
        JR.sendSuper(RandomPatrolAI.jclass, this, "jm_processKeyAI_1", this$keyDirection)
        if (this$changedDirection) {
            JR.sendSuper(RandomPatrolAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM1())
            JR.send(this, "jm_updateRandomDistance_0")
            this$changedDirection <- FALSE
        }
}
JR.defineMethod(RandomPatrolAI.jclass, "jm_processAI_1", RandomPatrolAI.jvm_processAI_1)

RandomPatrolAI.jvm_nextDirection_0 <- function(this) {
        JR.sendSuper(RandomPatrolAI.jclass, this, "jm_nextDirection_0")
        this$changedDirection <- TRUE
}
JR.defineMethod(RandomPatrolAI.jclass, "jm_nextDirection_0", RandomPatrolAI.jvm_nextDirection_0)



