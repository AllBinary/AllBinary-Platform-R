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
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals

GlobalsData.jclass <- JR.newClass("GlobalsData", function() JObject.jclass, function() list(),
    list(), FALSE)
GlobalsData.jcell_NAME <- NULL
GlobalsData.jclinitDone <- FALSE
GlobalsData.jclinit <- function() {
    if (!GlobalsData.jclinitDone) {
        GlobalsData.jclinitDone <<- TRUE
        GlobalsData.jcell_NAME <<- "GLOBALS_NAME"
    }
    invisible(NULL)
}
GlobalsData.jstatic_NAME <- function() { GlobalsData.jclinit(); GlobalsData.jcell_NAME }
GlobalsData.jsetstatic_NAME <- function(jvalue) { GlobalsData.jclinit(); GlobalsData.jcell_NAME <<- jvalue; invisible(jvalue) }

GlobalsData.jfields <- function(this) {
    invisible(NULL)
}

GlobalsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GlobalsData.jfields(this)
    invisible(this)
}
GlobalsData.jnew_0 <- function() { this <- JR.newObject(GlobalsData.jclass); GlobalsData.jinit_0(this); this }



