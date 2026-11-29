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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

ImageActionScriptOutputData.jclass <- JR.newClass("ImageActionScriptOutputData", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageActionScriptOutputData.jcell_NAME <- NULL
ImageActionScriptOutputData.jcell_SAVE <- NULL
ImageActionScriptOutputData.jcell_DISPLAY <- NULL
ImageActionScriptOutputData.jcell_TYPE <- NULL
ImageActionScriptOutputData.jcell_TYPES <- NULL
ImageActionScriptOutputData.jclinitDone <- FALSE
ImageActionScriptOutputData.jclinit <- function() {
    if (!ImageActionScriptOutputData.jclinitDone) {
        ImageActionScriptOutputData.jclinitDone <<- TRUE
        ImageActionScriptOutputData.jcell_NAME <<- "IMAGE_ACTION_OUTPUT_NAME"
        ImageActionScriptOutputData.jcell_SAVE <<- "SAVE_IMAGE_ACTION_OUTPUT_NAME"
        ImageActionScriptOutputData.jcell_DISPLAY <<- "DISPLAY_IMAGE_ACTION_OUTPUT_NAME"
        ImageActionScriptOutputData.jcell_TYPE <<- "TYPE_IMAGE_ACTION_OUTPUT_NAME"
        ImageActionScriptOutputData.jcell_TYPES <<- "TYPES_IMAGE_ACTION_OUTPUT_NAME"
    }
    invisible(NULL)
}
ImageActionScriptOutputData.jstatic_NAME <- function() { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_NAME }
ImageActionScriptOutputData.jsetstatic_NAME <- function(jvalue) { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_NAME <<- jvalue; invisible(jvalue) }
ImageActionScriptOutputData.jstatic_SAVE <- function() { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_SAVE }
ImageActionScriptOutputData.jsetstatic_SAVE <- function(jvalue) { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_SAVE <<- jvalue; invisible(jvalue) }
ImageActionScriptOutputData.jstatic_DISPLAY <- function() { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_DISPLAY }
ImageActionScriptOutputData.jsetstatic_DISPLAY <- function(jvalue) { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_DISPLAY <<- jvalue; invisible(jvalue) }
ImageActionScriptOutputData.jstatic_TYPE <- function() { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_TYPE }
ImageActionScriptOutputData.jsetstatic_TYPE <- function(jvalue) { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_TYPE <<- jvalue; invisible(jvalue) }
ImageActionScriptOutputData.jstatic_TYPES <- function() { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_TYPES }
ImageActionScriptOutputData.jsetstatic_TYPES <- function(jvalue) { ImageActionScriptOutputData.jclinit(); ImageActionScriptOutputData.jcell_TYPES <<- jvalue; invisible(jvalue) }

ImageActionScriptOutputData.jfields <- function(this) {
    invisible(NULL)
}

ImageActionScriptOutputData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageActionScriptOutputData.jfields(this)
    invisible(this)
}
ImageActionScriptOutputData.jnew_0 <- function() { this <- JR.newObject(ImageActionScriptOutputData.jclass); ImageActionScriptOutputData.jinit_0(this); this }



