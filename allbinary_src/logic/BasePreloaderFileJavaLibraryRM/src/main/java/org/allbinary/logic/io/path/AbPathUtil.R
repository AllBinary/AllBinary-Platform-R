# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic.io.path

AbPathUtil.jclass <- JR.newClass("AbPathUtil", function() JObject.jclass, function() list(),
    list(NO_ABPATH = NULL), FALSE)
AbPathUtil.jcell_instance <- NULL
AbPathUtil.jclinitDone <- FALSE
AbPathUtil.jclinit <- function() {
    if (!AbPathUtil.jclinitDone) {
        AbPathUtil.jclinitDone <<- TRUE
        AbPathUtil.jcell_instance <<- AbPathUtil.jnew_0()
    }
    invisible(NULL)
}
AbPathUtil.jstatic_instance <- function() { AbPathUtil.jclinit(); AbPathUtil.jcell_instance }
AbPathUtil.jsetstatic_instance <- function(jvalue) { AbPathUtil.jclinit(); AbPathUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AbPathUtil.jfields <- function(this) {
    this$NO_ABPATH <- AbPath.jm_createAbPath_0()
    invisible(NULL)
}
AbPathUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbPathUtil.jfields(this)
    invisible(this)
}
AbPathUtil.jnew_0 <- function() { this <- JR.newObject(AbPathUtil.jclass); AbPathUtil.jinit_0(this); this }

AbPathUtil.jm_getInstance_0 <- function() {
        return(AbPathUtil.jstatic_instance())
}



