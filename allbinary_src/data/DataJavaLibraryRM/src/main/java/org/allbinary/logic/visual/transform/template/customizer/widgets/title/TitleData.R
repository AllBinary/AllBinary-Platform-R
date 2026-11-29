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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

TitleData.jclass <- JR.newClass("TitleData", function() JObject.jclass, function() list(),
    list(NAME = NULL, TEXT = NULL, VIEWNAMEKEY = NULL, MAXLEN = 0), FALSE)
TitleData.jcell_instance <- NULL
TitleData.jclinitDone <- FALSE
TitleData.jclinit <- function() {
    if (!TitleData.jclinitDone) {
        TitleData.jclinitDone <<- TRUE
        TitleData.jcell_instance <<- TitleData.jnew_0()
    }
    invisible(NULL)
}
TitleData.jstatic_instance <- function() { TitleData.jclinit(); TitleData.jcell_instance }
TitleData.jsetstatic_instance <- function(jvalue) { TitleData.jclinit(); TitleData.jcell_instance <<- jvalue; invisible(jvalue) }

TitleData.jfields <- function(this) {
    this$NAME <- "TITLE_NAME"
    this$TEXT <- "TITLE_TEXT"
    this$VIEWNAMEKEY <- "Title"
    this$MAXLEN <- 255
    invisible(NULL)
}

TitleData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TitleData.jfields(this)
    invisible(this)
}
TitleData.jnew_0 <- function() { this <- JR.newObject(TitleData.jclass); TitleData.jinit_0(this); this }

TitleData.jm_getInstance_0 <- function() {
        return(TitleData.jstatic_instance())
}



