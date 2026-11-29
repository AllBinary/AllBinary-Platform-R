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

TerrainEvent.jclass <- JR.newClass("TerrainEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(basicTerrainInfo = NULL), FALSE)
TerrainEvent.jclinitDone <- FALSE
TerrainEvent.jclinit <- function() {
    if (!TerrainEvent.jclinitDone) {
        TerrainEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TerrainEvent.jfields <- function(this) {
    this$basicTerrainInfo <- BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO()
    invisible(NULL)
}

TerrainEvent.jinit_1 <- function(this, basicTerrainInfo) {
        AllBinaryEventObject.jinit_1(this, basicTerrainInfo)
        TerrainEvent.jfields(this)
        JR.send(this, "jm_setBasicTerrainInfo_1", this$basicTerrainInfo)
    invisible(this)
}
TerrainEvent.jnew_1 <- function(jp1) { this <- JR.newObject(TerrainEvent.jclass); TerrainEvent.jinit_1(this, jp1); this }

TerrainEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "TerrainEvent: \n")
        JR.send(stringBuffer, "jm_append_1", "LayerInterface: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$basicTerrainInfo))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TerrainEvent.jclass, "jm_toString_0", TerrainEvent.jvm_toString_0)

TerrainEvent.jvm_getBasicTerrainInfo_0 <- function(this) {
        return(this$basicTerrainInfo)
}
JR.defineMethod(TerrainEvent.jclass, "jm_getBasicTerrainInfo_0", TerrainEvent.jvm_getBasicTerrainInfo_0)

TerrainEvent.jvm_setBasicTerrainInfo_1 <- function(this, basicTerrainInfo) {
        this$basicTerrainInfo <- basicTerrainInfo
}
JR.defineMethod(TerrainEvent.jclass, "jm_setBasicTerrainInfo_1", TerrainEvent.jvm_setBasicTerrainInfo_1)

TerrainEvent.jvm_setBasicTerrainInfoForCircularStaticPool_1 <- function(this, basicTerrainInfo) {
        this$basicTerrainInfo <- basicTerrainInfo
}
JR.defineMethod(TerrainEvent.jclass, "jm_setBasicTerrainInfoForCircularStaticPool_1", TerrainEvent.jvm_setBasicTerrainInfoForCircularStaticPool_1)



