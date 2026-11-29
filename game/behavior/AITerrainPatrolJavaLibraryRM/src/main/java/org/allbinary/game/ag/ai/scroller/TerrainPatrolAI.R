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

TerrainPatrolAI.jclass <- JR.newClass("TerrainPatrolAI", function() PacePatrolAI.jclass, function() list(),
    list(terrainEventListener = NULL, DOWN = NULL, CLIFF = NULL), FALSE)
TerrainPatrolAI.jclinitDone <- FALSE
TerrainPatrolAI.jclinit <- function() {
    if (!TerrainPatrolAI.jclinitDone) {
        TerrainPatrolAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TerrainPatrolAI.jfields <- function(this) {
    this$terrainEventListener <- TerrainEventListener.jnew_0()
    this$DOWN <- JR.get(AngleFactory.jm_getInstance_0(), "DOWN")
    this$CLIFF <- BasicTerrainInfo.jnew_1(this$DOWN)
    invisible(NULL)
}

TerrainPatrolAI.jinit_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        PacePatrolAI.jinit_3(this, hashtable, ownerLayerInterface, gameInput)
        TerrainPatrolAI.jfields(this)
        JR.send(TerrainEventHandler.jm_getInstance_1(ownerLayerInterface), "jm_addListener_1", this$terrainEventListener)
        JR.send(this$terrainEventListener, "jm_onTerrainEvent_1", JR.send(TerrainEventCircularStaticPool.jm_getInstance_0(), "jm_getNext_1", this$CLIFF))
    invisible(this)
}
TerrainPatrolAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TerrainPatrolAI.jclass); TerrainPatrolAI.jinit_3(this, jp1, jp2, jp3); this }

TerrainPatrolAI.jvm_update_0 <- function(this) {
        JR.sendSuper(TerrainPatrolAI.jclass, this, "jm_update_0")
        JR.send(this, "jm_changeDirectionIfCliffReached_0")
}
JR.defineMethod(TerrainPatrolAI.jclass, "jm_update_0", TerrainPatrolAI.jvm_update_0)

TerrainPatrolAI.jvm_changeDirectionIfCliffReached_0 <- function(this) {
        list <- JR.send(this$terrainEventListener, "jm_getList_0")
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            terrainEvent <- JR.send(list, "jm_removeAt_1", index)
            basicTerrainInfo <- JR.send(terrainEvent, "jm_getBasicTerrainInfo_0")
            angle <- JR.send(basicTerrainInfo, "jm_getAngle_0")
            if (JR.same(angle, this$DOWN)) {
                JR.send(this, "jm_nextDirection_0")
                if (!this$isFollowLimitedByTerrain) {
                    JR.send(this$logUtil, "jm_putF_3", "Following Limited", this, "onTerrainEvent")
                    this$isFollowLimitedByTerrain <- TRUE
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TerrainPatrolAI.jclass, "jm_changeDirectionIfCliffReached_0", TerrainPatrolAI.jvm_changeDirectionIfCliffReached_0)



