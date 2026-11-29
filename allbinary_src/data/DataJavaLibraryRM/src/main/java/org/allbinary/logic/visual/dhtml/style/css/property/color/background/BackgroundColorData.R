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
# package org.allbinary.logic.visual.dhtml.style.css.property.color.background

BackgroundColorData.jclass <- JR.newClass("BackgroundColorData", function() JObject.jclass, function() list(),
    list(VALUE = NULL), FALSE)
BackgroundColorData.jcell_instance <- NULL
BackgroundColorData.jclinitDone <- FALSE
BackgroundColorData.jclinit <- function() {
    if (!BackgroundColorData.jclinitDone) {
        BackgroundColorData.jclinitDone <<- TRUE
        BackgroundColorData.jcell_instance <<- BackgroundColorData.jnew_0()
    }
    invisible(NULL)
}
BackgroundColorData.jstatic_instance <- function() { BackgroundColorData.jclinit(); BackgroundColorData.jcell_instance }
BackgroundColorData.jsetstatic_instance <- function(jvalue) { BackgroundColorData.jclinit(); BackgroundColorData.jcell_instance <<- jvalue; invisible(jvalue) }

BackgroundColorData.jfields <- function(this) {
    this$VALUE <- "background-color"
    invisible(NULL)
}

BackgroundColorData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BackgroundColorData.jfields(this)
    invisible(this)
}
BackgroundColorData.jnew_0 <- function() { this <- JR.newObject(BackgroundColorData.jclass); BackgroundColorData.jinit_0(this); this }

BackgroundColorData.jm_getInstance_0 <- function() {
        return(BackgroundColorData.jstatic_instance())
}



