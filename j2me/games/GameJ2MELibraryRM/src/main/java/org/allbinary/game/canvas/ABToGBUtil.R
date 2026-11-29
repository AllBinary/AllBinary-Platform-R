# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.canvas

ABToGBUtil.jclass <- JR.newClass("ABToGBUtil", function() JObject.jclass, function() list(),
    list(abCanvas = NULL, allBinaryGameLayerManager = NULL), FALSE)
ABToGBUtil.jcell_instance <- NULL
ABToGBUtil.jclinitDone <- FALSE
ABToGBUtil.jclinit <- function() {
    if (!ABToGBUtil.jclinitDone) {
        ABToGBUtil.jclinitDone <<- TRUE
        ABToGBUtil.jcell_instance <<- ABToGBUtil.jnew_0()
    }
    invisible(NULL)
}
ABToGBUtil.jstatic_instance <- function() { ABToGBUtil.jclinit(); ABToGBUtil.jcell_instance }
ABToGBUtil.jsetstatic_instance <- function(jvalue) { ABToGBUtil.jclinit(); ABToGBUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ABToGBUtil.jfields <- function(this) {
    this$abCanvas <- NullCanvas.jstatic_NULL_CANVAS()
    this$allBinaryGameLayerManager <- AllBinaryGameLayerManager.jm_getNullInstance_0()
    invisible(NULL)
}
ABToGBUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ABToGBUtil.jfields(this)
    invisible(this)
}
ABToGBUtil.jnew_0 <- function() { this <- JR.newObject(ABToGBUtil.jclass); ABToGBUtil.jinit_0(this); this }

ABToGBUtil.jm_getInstance_0 <- function() {
        return(ABToGBUtil.jstatic_instance())
}



