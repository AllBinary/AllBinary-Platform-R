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

TerrainEventFactory.jclass <- JR.newClass("TerrainEventFactory", function() JObject.jclass, function() list(AllBinaryEventObjectFactoryInterface.jclass),
    list(), FALSE)
TerrainEventFactory.jclinitDone <- FALSE
TerrainEventFactory.jclinit <- function() {
    if (!TerrainEventFactory.jclinitDone) {
        TerrainEventFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TerrainEventFactory.jfields <- function(this) {
    invisible(NULL)
}

TerrainEventFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TerrainEventFactory.jfields(this)
    invisible(this)
}
TerrainEventFactory.jnew_0 <- function() { this <- JR.newObject(TerrainEventFactory.jclass); TerrainEventFactory.jinit_0(this); this }

TerrainEventFactory.jvm_getInstance_0 <- function(this) {
        return(TerrainEvent.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")))
}
JR.defineMethod(TerrainEventFactory.jclass, "jm_getInstance_0", TerrainEventFactory.jvm_getInstance_0)



