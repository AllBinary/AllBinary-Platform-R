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
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layer

LayerCaptionResources.jclass <- JR.newClass("LayerCaptionResources", function() JObject.jclass, function() list(),
    list(RESOURCE = NULL), FALSE)
LayerCaptionResources.jcell_instance <- NULL
LayerCaptionResources.jclinitDone <- FALSE
LayerCaptionResources.jclinit <- function() {
    if (!LayerCaptionResources.jclinitDone) {
        LayerCaptionResources.jclinitDone <<- TRUE
        LayerCaptionResources.jcell_instance <<- LayerCaptionResources.jnew_0()
    }
    invisible(NULL)
}
LayerCaptionResources.jstatic_instance <- function() { LayerCaptionResources.jclinit(); LayerCaptionResources.jcell_instance }
LayerCaptionResources.jsetstatic_instance <- function(jvalue) { LayerCaptionResources.jclinit(); LayerCaptionResources.jcell_instance <<- jvalue; invisible(jvalue) }

LayerCaptionResources.jfields <- function(this) {
    this$RESOURCE <- "/unit_message_bubbled_box.png"
    invisible(NULL)
}

LayerCaptionResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerCaptionResources.jfields(this)
    invisible(this)
}
LayerCaptionResources.jnew_0 <- function() { this <- JR.newObject(LayerCaptionResources.jclass); LayerCaptionResources.jinit_0(this); this }

LayerCaptionResources.jm_getInstance_0 <- function() {
        return(LayerCaptionResources.jstatic_instance())
}



