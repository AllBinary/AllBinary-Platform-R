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
# package org.allbinary.midlet

MidletIcon.jclass <- JR.newClass("MidletIcon", function() JObject.jclass, function() list(),
    list(), FALSE)
MidletIcon.jcell_RESOURCE <- NULL
MidletIcon.jclinitDone <- FALSE
MidletIcon.jclinit <- function() {
    if (!MidletIcon.jclinitDone) {
        MidletIcon.jclinitDone <<- TRUE
        MidletIcon.jcell_RESOURCE <<- "icon"
    }
    invisible(NULL)
}
MidletIcon.jstatic_RESOURCE <- function() { MidletIcon.jclinit(); MidletIcon.jcell_RESOURCE }
MidletIcon.jsetstatic_RESOURCE <- function(jvalue) { MidletIcon.jclinit(); MidletIcon.jcell_RESOURCE <<- jvalue; invisible(jvalue) }

MidletIcon.jfields <- function(this) {
    invisible(NULL)
}
MidletIcon.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MidletIcon.jfields(this)
    invisible(this)
}
MidletIcon.jnew_0 <- function() { this <- JR.newObject(MidletIcon.jclass); MidletIcon.jinit_0(this); this }



