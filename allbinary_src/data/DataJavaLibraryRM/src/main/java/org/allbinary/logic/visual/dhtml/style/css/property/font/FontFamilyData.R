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
# package org.allbinary.logic.visual.dhtml.style.css.property.font

FontFamilyData.jclass <- JR.newClass("FontFamilyData", function() JObject.jclass, function() list(),
    list(NAME = NULL, VALUE = NULL), FALSE)
FontFamilyData.jcell_instance <- NULL
FontFamilyData.jclinitDone <- FALSE
FontFamilyData.jclinit <- function() {
    if (!FontFamilyData.jclinitDone) {
        FontFamilyData.jclinitDone <<- TRUE
        FontFamilyData.jcell_instance <<- FontFamilyData.jnew_0()
    }
    invisible(NULL)
}
FontFamilyData.jstatic_instance <- function() { FontFamilyData.jclinit(); FontFamilyData.jcell_instance }
FontFamilyData.jsetstatic_instance <- function(jvalue) { FontFamilyData.jclinit(); FontFamilyData.jcell_instance <<- jvalue; invisible(jvalue) }

FontFamilyData.jfields <- function(this) {
    this$NAME <- "FONT_FAMILY_NAME"
    this$VALUE <- "font-family"
    invisible(NULL)
}

FontFamilyData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FontFamilyData.jfields(this)
    invisible(this)
}
FontFamilyData.jnew_0 <- function() { this <- JR.newObject(FontFamilyData.jclass); FontFamilyData.jinit_0(this); this }

FontFamilyData.jm_getInstance_0 <- function() {
        return(FontFamilyData.jstatic_instance())
}



