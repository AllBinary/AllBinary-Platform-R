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

FontFamilyView.jclass <- JR.newClass("FontFamilyView", function() CssPropertyView.jclass, function() list(),
    list(), FALSE)
FontFamilyView.jclinitDone <- FALSE
FontFamilyView.jclinit <- function() {
    if (!FontFamilyView.jclinitDone) {
        FontFamilyView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FontFamilyView.jfields <- function(this) {
    invisible(NULL)
}

FontFamilyView.jinit_0 <- function(this) {
        CssPropertyView.jinit_1(this, CssProperty.jnew_1(JR.get(FontFamilyData.jm_getInstance_0(), "VALUE")))
        FontFamilyView.jfields(this)
    invisible(this)
}
FontFamilyView.jnew_0 <- function() { this <- JR.newObject(FontFamilyView.jclass); FontFamilyView.jinit_0(this); this }

FontFamilyView.jinit_1 <- function(this, node) {
        CssPropertyView.jinit_1(this, CssProperty.jnew_1(node))
        FontFamilyView.jfields(this)
    invisible(this)
}
FontFamilyView.jnew_1 <- function(jp1) { this <- JR.newObject(FontFamilyView.jclass); FontFamilyView.jinit_1(this, jp1); this }



