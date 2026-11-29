# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

PlayerOwnedRTSLayers.jclass <- JR.newClass("PlayerOwnedRTSLayers", function() JObject.jclass, function() list(),
    list(rtsLayerList = NULL), FALSE)
PlayerOwnedRTSLayers.jclinitDone <- FALSE
PlayerOwnedRTSLayers.jclinit <- function() {
    if (!PlayerOwnedRTSLayers.jclinitDone) {
        PlayerOwnedRTSLayers.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlayerOwnedRTSLayers.jfields <- function(this) {
    this$rtsLayerList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
PlayerOwnedRTSLayers.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlayerOwnedRTSLayers.jfields(this)
    invisible(this)
}
PlayerOwnedRTSLayers.jnew_0 <- function() { this <- JR.newObject(PlayerOwnedRTSLayers.jclass); PlayerOwnedRTSLayers.jinit_0(this); this }

PlayerOwnedRTSLayers.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "All: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$rtsLayerList, "jm_size_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(PlayerOwnedRTSLayers.jclass, "jm_toString_0", PlayerOwnedRTSLayers.jvm_toString_0)



