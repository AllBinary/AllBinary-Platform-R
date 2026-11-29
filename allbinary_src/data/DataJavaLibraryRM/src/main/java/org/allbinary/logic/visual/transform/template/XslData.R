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
# package org.allbinary.logic.visual.transform.template

XslData.jclass <- JR.newClass("XslData", function() JObject.jclass, function() list(),
    list(NAME = NULL, ROOT_IMPORT_URI = NULL), FALSE)
XslData.jcell_instance <- NULL
XslData.jclinitDone <- FALSE
XslData.jclinit <- function() {
    if (!XslData.jclinitDone) {
        XslData.jclinitDone <<- TRUE
        XslData.jcell_instance <<- XslData.jnew_0()
    }
    invisible(NULL)
}
XslData.jstatic_instance <- function() { XslData.jclinit(); XslData.jcell_instance }
XslData.jsetstatic_instance <- function(jvalue) { XslData.jclinit(); XslData.jcell_instance <<- jvalue; invisible(jvalue) }

XslData.jfields <- function(this) {
    this$NAME <- "XSL_NAME"
    this$ROOT_IMPORT_URI <- "ROOT_IMPORT_URI"
    invisible(NULL)
}

XslData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    XslData.jfields(this)
    invisible(this)
}
XslData.jnew_0 <- function() { this <- JR.newObject(XslData.jclass); XslData.jinit_0(this); this }

XslData.jm_getInstance_0 <- function() {
        return(XslData.jstatic_instance())
}



