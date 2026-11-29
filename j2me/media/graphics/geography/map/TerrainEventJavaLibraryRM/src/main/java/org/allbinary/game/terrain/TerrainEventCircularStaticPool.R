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
# package org.allbinary.game.terrain

TerrainEventCircularStaticPool.jclass <- JR.newClass("TerrainEventCircularStaticPool", function() JObject.jclass, function() list(),
    list(EVENT_POOL = NULL), FALSE)
TerrainEventCircularStaticPool.jcell_instance <- NULL
TerrainEventCircularStaticPool.jclinitDone <- FALSE
TerrainEventCircularStaticPool.jclinit <- function() {
    if (!TerrainEventCircularStaticPool.jclinitDone) {
        TerrainEventCircularStaticPool.jclinitDone <<- TRUE
        TerrainEventCircularStaticPool.jcell_instance <<- TerrainEventCircularStaticPool.jnew_0()
    }
    invisible(NULL)
}
TerrainEventCircularStaticPool.jstatic_instance <- function() { TerrainEventCircularStaticPool.jclinit(); TerrainEventCircularStaticPool.jcell_instance }
TerrainEventCircularStaticPool.jsetstatic_instance <- function(jvalue) { TerrainEventCircularStaticPool.jclinit(); TerrainEventCircularStaticPool.jcell_instance <<- jvalue; invisible(jvalue) }

TerrainEventCircularStaticPool.jfields <- function(this) {
    this$EVENT_POOL <- AllBinaryEventCircularPool.jnew_1(20)
    invisible(NULL)
}
TerrainEventCircularStaticPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TerrainEventCircularStaticPool.jfields(this)
    invisible(this)
}
TerrainEventCircularStaticPool.jnew_0 <- function() { this <- JR.newObject(TerrainEventCircularStaticPool.jclass); TerrainEventCircularStaticPool.jinit_0(this); this }

TerrainEventCircularStaticPool.jm_getInstance_0 <- function() {
        return(TerrainEventCircularStaticPool.jstatic_instance())
}

TerrainEventCircularStaticPool.jvm_init_0 <- function(this) {
        JR.send(this$EVENT_POOL, "jm_initAllBinaryEventCircularPool_1", TerrainEventFactory.jnew_0())
}
JR.defineMethod(TerrainEventCircularStaticPool.jclass, "jm_init_0", TerrainEventCircularStaticPool.jvm_init_0)

TerrainEventCircularStaticPool.jvm_getNext_1 <- function(this, basicTerrainInfo) {
        trackingEvent <- JR.send(this$EVENT_POOL, "jm_getNextInstance_0")
        JR.send(trackingEvent, "jm_setBasicTerrainInfoForCircularStaticPool_1", basicTerrainInfo)
        return(trackingEvent)
}
JR.defineMethod(TerrainEventCircularStaticPool.jclass, "jm_getNext_1", TerrainEventCircularStaticPool.jvm_getNext_1)



