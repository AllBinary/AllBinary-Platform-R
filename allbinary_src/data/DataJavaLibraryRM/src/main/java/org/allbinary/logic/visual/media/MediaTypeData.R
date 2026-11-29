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
# package org.allbinary.logic.visual.media

MediaTypeData.jclass <- JR.newClass("MediaTypeData", function() JObject.jclass, function() list(),
    list(RESIZABLE_MEDIA = NULL, NOT_RESIZABLE_MEDIA = NULL), FALSE)
MediaTypeData.jcell_instance <- NULL
MediaTypeData.jclinitDone <- FALSE
MediaTypeData.jclinit <- function() {
    if (!MediaTypeData.jclinitDone) {
        MediaTypeData.jclinitDone <<- TRUE
        MediaTypeData.jcell_instance <<- MediaTypeData.jnew_0()
    }
    invisible(NULL)
}
MediaTypeData.jstatic_instance <- function() { MediaTypeData.jclinit(); MediaTypeData.jcell_instance }
MediaTypeData.jsetstatic_instance <- function(jvalue) { MediaTypeData.jclinit(); MediaTypeData.jcell_instance <<- jvalue; invisible(jvalue) }

MediaTypeData.jfields <- function(this) {
    this$RESIZABLE_MEDIA <- "RESIZABLE_MEDIA"
    this$NOT_RESIZABLE_MEDIA <- "NOT_RESIZABLE_MEDIA"
    invisible(NULL)
}

MediaTypeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MediaTypeData.jfields(this)
    invisible(this)
}
MediaTypeData.jnew_0 <- function() { this <- JR.newObject(MediaTypeData.jclass); MediaTypeData.jinit_0(this); this }

MediaTypeData.jm_getInstance_0 <- function() {
        return(MediaTypeData.jstatic_instance())
}



