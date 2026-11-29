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
# package org.allbinary.logic.visual.theme

ThemeData.jclass <- JR.newClass("ThemeData", function() JObject.jclass, function() list(),
    list(NAME = NULL, PATH = NULL, PREVIEW_IMAGE_NAME = NULL, PREVIEW_IMAGE_PATH = NULL), FALSE)
ThemeData.jcell_instance <- NULL
ThemeData.jclinitDone <- FALSE
ThemeData.jclinit <- function() {
    if (!ThemeData.jclinitDone) {
        ThemeData.jclinitDone <<- TRUE
        ThemeData.jcell_instance <<- ThemeData.jnew_0()
    }
    invisible(NULL)
}
ThemeData.jstatic_instance <- function() { ThemeData.jclinit(); ThemeData.jcell_instance }
ThemeData.jsetstatic_instance <- function(jvalue) { ThemeData.jclinit(); ThemeData.jcell_instance <<- jvalue; invisible(jvalue) }

ThemeData.jfields <- function(this) {
    this$NAME <- "THEME_NAME"
    this$PATH <- "THEME_PATH"
    this$PREVIEW_IMAGE_NAME <- "THEME_PREVIEW_IMAGE_NAME"
    this$PREVIEW_IMAGE_PATH <- "THEME_PREVIEW_IMAGE_PATH"
    invisible(NULL)
}

ThemeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThemeData.jfields(this)
    invisible(this)
}
ThemeData.jnew_0 <- function() { this <- JR.newObject(ThemeData.jclass); ThemeData.jinit_0(this); this }

ThemeData.jm_getInstance_0 <- function() {
        return(ThemeData.jstatic_instance())
}



