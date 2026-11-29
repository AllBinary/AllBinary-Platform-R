# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

AdvancedRTSLayerUtil.jclass <- JR.newClass("AdvancedRTSLayerUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AdvancedRTSLayerUtil.jcell_instance <- NULL
AdvancedRTSLayerUtil.jclinitDone <- FALSE
AdvancedRTSLayerUtil.jclinit <- function() {
    if (!AdvancedRTSLayerUtil.jclinitDone) {
        AdvancedRTSLayerUtil.jclinitDone <<- TRUE
        AdvancedRTSLayerUtil.jcell_instance <<- AdvancedRTSLayerUtil.jnew_0()
    }
    invisible(NULL)
}
AdvancedRTSLayerUtil.jstatic_instance <- function() { AdvancedRTSLayerUtil.jclinit(); AdvancedRTSLayerUtil.jcell_instance }
AdvancedRTSLayerUtil.jsetstatic_instance <- function(jvalue) { AdvancedRTSLayerUtil.jclinit(); AdvancedRTSLayerUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AdvancedRTSLayerUtil.jfields <- function(this) {
    invisible(NULL)
}
AdvancedRTSLayerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvancedRTSLayerUtil.jfields(this)
    invisible(this)
}
AdvancedRTSLayerUtil.jnew_0 <- function() { this <- JR.newObject(AdvancedRTSLayerUtil.jclass); AdvancedRTSLayerUtil.jinit_0(this); this }

AdvancedRTSLayerUtil.jm_getInstance_0 <- function() {
        return(AdvancedRTSLayerUtil.jstatic_instance())
}

AdvancedRTSLayerUtil.jvm_createFakeRTSLayerHashtable_1 <- function(this, baseRaceTrackGeographicMap) {
        hashtable <- JR.send(RTSLayerUtil.jm_getInstance_0(), "jm_createFakeRTSLayerHashtable_1", baseRaceTrackGeographicMap)
        JR.send(hashtable, "jm_put_2", WorkWaypoint.jstatic_ID(), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 50))
        return(hashtable)
}
JR.defineMethod(AdvancedRTSLayerUtil.jclass, "jm_createFakeRTSLayerHashtable_1", AdvancedRTSLayerUtil.jvm_createFakeRTSLayerHashtable_1)



