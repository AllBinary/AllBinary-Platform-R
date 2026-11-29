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

ThemesData.jclass <- JR.newClass("ThemesData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
ThemesData.jcell_instance <- NULL
ThemesData.jclinitDone <- FALSE
ThemesData.jclinit <- function() {
    if (!ThemesData.jclinitDone) {
        ThemesData.jclinitDone <<- TRUE
        ThemesData.jcell_instance <<- ThemesData.jnew_0()
    }
    invisible(NULL)
}
ThemesData.jstatic_instance <- function() { ThemesData.jclinit(); ThemesData.jcell_instance }
ThemesData.jsetstatic_instance <- function(jvalue) { ThemesData.jclinit(); ThemesData.jcell_instance <<- jvalue; invisible(jvalue) }

ThemesData.jfields <- function(this) {
    this$NAME <- "THEMES_NAME"
    invisible(NULL)
}

ThemesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThemesData.jfields(this)
    invisible(this)
}
ThemesData.jnew_0 <- function() { this <- JR.newObject(ThemesData.jclass); ThemesData.jinit_0(this); this }

ThemesData.jm_getInstance_0 <- function() {
        return(ThemesData.jstatic_instance())
}



