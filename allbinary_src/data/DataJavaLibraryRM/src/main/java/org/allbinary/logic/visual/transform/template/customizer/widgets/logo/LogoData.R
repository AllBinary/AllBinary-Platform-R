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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

LogoData.jclass <- JR.newClass("LogoData", function() JObject.jclass, function() list(),
    list(NAME = NULL, IMAGEPATH = NULL, IMAGEFILENAME = NULL, IMAGE = NULL), FALSE)
LogoData.jcell_instance <- NULL
LogoData.jclinitDone <- FALSE
LogoData.jclinit <- function() {
    if (!LogoData.jclinitDone) {
        LogoData.jclinitDone <<- TRUE
        LogoData.jcell_instance <<- LogoData.jnew_0()
    }
    invisible(NULL)
}
LogoData.jstatic_instance <- function() { LogoData.jclinit(); LogoData.jcell_instance }
LogoData.jsetstatic_instance <- function(jvalue) { LogoData.jclinit(); LogoData.jcell_instance <<- jvalue; invisible(jvalue) }

LogoData.jfields <- function(this) {
    this$NAME <- "LOGO_NAME"
    this$IMAGEPATH <- "LOGO_IMAGE_PATH"
    this$IMAGEFILENAME <- "LOGO_IMAGE_FILE_NAME"
    this$IMAGE <- "LOGO_IMAGE"
    invisible(NULL)
}

LogoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogoData.jfields(this)
    invisible(this)
}
LogoData.jnew_0 <- function() { this <- JR.newObject(LogoData.jclass); LogoData.jinit_0(this); this }

LogoData.jm_getInstance_0 <- function() {
        return(LogoData.jstatic_instance())
}



