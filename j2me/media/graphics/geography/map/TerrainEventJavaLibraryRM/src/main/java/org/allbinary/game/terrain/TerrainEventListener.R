# Generated Code Do Not Modify
# package org.allbinary.game.terrain

TerrainEventListener.jclass <- JR.newClass("TerrainEventListener", function() JObject.jclass, function() list(TerrainEventListenerInterface.jclass),
    list(list = NULL), FALSE)
TerrainEventListener.jclinitDone <- FALSE
TerrainEventListener.jclinit <- function() {
    if (!TerrainEventListener.jclinitDone) {
        TerrainEventListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TerrainEventListener.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
TerrainEventListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TerrainEventListener.jfields(this)
    invisible(this)
}
TerrainEventListener.jnew_0 <- function() { this <- JR.newObject(TerrainEventListener.jclass); TerrainEventListener.jinit_0(this); this }

TerrainEventListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(TerrainEventListener.jclass, "jm_onEvent_1", TerrainEventListener.jvm_onEvent_1)

TerrainEventListener.jvm_onTerrainEvent_1 <- function(this, terrainEvent) {
        JR.send(this$list, "jm_clear_0")
        JR.send(this$list, "jm_add_1", terrainEvent)
}
JR.defineMethod(TerrainEventListener.jclass, "jm_onTerrainEvent_1", TerrainEventListener.jvm_onTerrainEvent_1)

TerrainEventListener.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(TerrainEventListener.jclass, "jm_getList_0", TerrainEventListener.jvm_getList_0)



