# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

SWTUtil.jclass <- JR.newClass("SWTUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
SWTUtil.jcell_isSWT <- FALSE
SWTUtil.jcell_SWT <- NULL
SWTUtil.jclinitDone <- FALSE
SWTUtil.jclinit <- function() {
    if (!SWTUtil.jclinitDone) {
        SWTUtil.jclinitDone <<- TRUE
        SWTUtil.jcell_isSWT <<- FALSE
        SWTUtil.jcell_SWT <<- "SWT"
    }
    invisible(NULL)
}
SWTUtil.jstatic_isSWT <- function() { SWTUtil.jclinit(); SWTUtil.jcell_isSWT }
SWTUtil.jsetstatic_isSWT <- function(jvalue) { SWTUtil.jclinit(); SWTUtil.jcell_isSWT <<- jvalue; invisible(jvalue) }
SWTUtil.jstatic_SWT <- function() { SWTUtil.jclinit(); SWTUtil.jcell_SWT }
SWTUtil.jsetstatic_SWT <- function(jvalue) { SWTUtil.jclinit(); SWTUtil.jcell_SWT <<- jvalue; invisible(jvalue) }

SWTUtil.jfields <- function(this) {
    invisible(NULL)
}
SWTUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SWTUtil.jfields(this)
    invisible(this)
}
SWTUtil.jnew_0 <- function() { this <- JR.newObject(SWTUtil.jclass); SWTUtil.jinit_0(this); this }



