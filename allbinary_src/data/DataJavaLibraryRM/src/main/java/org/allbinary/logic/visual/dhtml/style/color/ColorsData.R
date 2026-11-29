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
# package org.allbinary.logic.visual.dhtml.style.color

ColorsData.jclass <- JR.newClass("ColorsData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
ColorsData.jcell_instance <- NULL
ColorsData.jclinitDone <- FALSE
ColorsData.jclinit <- function() {
    if (!ColorsData.jclinitDone) {
        ColorsData.jclinitDone <<- TRUE
        ColorsData.jcell_instance <<- ColorsData.jnew_0()
    }
    invisible(NULL)
}
ColorsData.jstatic_instance <- function() { ColorsData.jclinit(); ColorsData.jcell_instance }
ColorsData.jsetstatic_instance <- function(jvalue) { ColorsData.jclinit(); ColorsData.jcell_instance <<- jvalue; invisible(jvalue) }

ColorsData.jfields <- function(this) {
    this$NAME <- "COLORS_NAME"
    invisible(NULL)
}

ColorsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorsData.jfields(this)
    invisible(this)
}
ColorsData.jnew_0 <- function() { this <- JR.newObject(ColorsData.jclass); ColorsData.jinit_0(this); this }

ColorsData.jm_getInstance_0 <- function() {
        return(ColorsData.jstatic_instance())
}



