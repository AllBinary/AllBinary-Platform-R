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

BasicTerrainInfo.jclass <- JR.newClass("BasicTerrainInfo", function() JObject.jclass, function() list(),
    list(angle = NULL), FALSE)
BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO <- NULL
BasicTerrainInfo.jclinitDone <- FALSE
BasicTerrainInfo.jclinit <- function() {
    if (!BasicTerrainInfo.jclinitDone) {
        BasicTerrainInfo.jclinitDone <<- TRUE
        BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO <<- BasicTerrainInfo.jnew_1(JR.get(AngleFactory.jm_getInstance_0(), "NOT_ANGLE"))
    }
    invisible(NULL)
}
BasicTerrainInfo.jstatic_NULL_BASIC_TERRAIN_INFO <- function() { BasicTerrainInfo.jclinit(); BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO }
BasicTerrainInfo.jsetstatic_NULL_BASIC_TERRAIN_INFO <- function(jvalue) { BasicTerrainInfo.jclinit(); BasicTerrainInfo.jcell_NULL_BASIC_TERRAIN_INFO <<- jvalue; invisible(jvalue) }

BasicTerrainInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicTerrainInfo.jinit_1 <- function(this, angle) {
    JObject.jinit_0(this)
    BasicTerrainInfo.jfields(this)
        this$angle <- angle
    invisible(this)
}
BasicTerrainInfo.jnew_1 <- function(jp1) { this <- JR.newObject(BasicTerrainInfo.jclass); BasicTerrainInfo.jinit_1(this, jp1); this }

BasicTerrainInfo.jvm_getAngle_0 <- function(this) {
        return(this$angle)
}
JR.defineMethod(BasicTerrainInfo.jclass, "jm_getAngle_0", BasicTerrainInfo.jvm_getAngle_0)

BasicTerrainInfo.jvm_setAngle_1 <- function(this, angle) {
        this$angle <- angle
}
JR.defineMethod(BasicTerrainInfo.jclass, "jm_setAngle_1", BasicTerrainInfo.jvm_setAngle_1)



