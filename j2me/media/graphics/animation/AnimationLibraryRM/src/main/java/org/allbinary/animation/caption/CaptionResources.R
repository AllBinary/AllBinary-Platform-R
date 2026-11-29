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
# package org.allbinary.animation.caption

CaptionResources.jclass <- JR.newClass("CaptionResources", function() JObject.jclass, function() list(),
    list(), FALSE)
CaptionResources.jcell_RESOURCE <- NULL
CaptionResources.jclinitDone <- FALSE
CaptionResources.jclinit <- function() {
    if (!CaptionResources.jclinitDone) {
        CaptionResources.jclinitDone <<- TRUE
        CaptionResources.jcell_RESOURCE <<- "/character_message_bubbled_box.png"
    }
    invisible(NULL)
}
CaptionResources.jstatic_RESOURCE <- function() { CaptionResources.jclinit(); CaptionResources.jcell_RESOURCE }
CaptionResources.jsetstatic_RESOURCE <- function(jvalue) { CaptionResources.jclinit(); CaptionResources.jcell_RESOURCE <<- jvalue; invisible(jvalue) }

CaptionResources.jfields <- function(this) {
    invisible(NULL)
}
CaptionResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CaptionResources.jfields(this)
    invisible(this)
}
CaptionResources.jnew_0 <- function() { this <- JR.newObject(CaptionResources.jclass); CaptionResources.jinit_0(this); this }



