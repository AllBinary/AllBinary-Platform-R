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

MidletStrings.jclass <- JR.newClass("MidletStrings", function() JObject.jclass, function() list(),
    list(COMMAND_ACTION = NULL), FALSE)
MidletStrings.jcell_instance <- NULL
MidletStrings.jclinitDone <- FALSE
MidletStrings.jclinit <- function() {
    if (!MidletStrings.jclinitDone) {
        MidletStrings.jclinitDone <<- TRUE
        MidletStrings.jcell_instance <<- MidletStrings.jnew_0()
    }
    invisible(NULL)
}
MidletStrings.jstatic_instance <- function() { MidletStrings.jclinit(); MidletStrings.jcell_instance }
MidletStrings.jsetstatic_instance <- function(jvalue) { MidletStrings.jclinit(); MidletStrings.jcell_instance <<- jvalue; invisible(jvalue) }

MidletStrings.jfields <- function(this) {
    this$COMMAND_ACTION <- "commandAction"
    invisible(NULL)
}
MidletStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MidletStrings.jfields(this)
    invisible(this)
}
MidletStrings.jnew_0 <- function() { this <- JR.newObject(MidletStrings.jclass); MidletStrings.jinit_0(this); this }

MidletStrings.jm_getInstance_0 <- function() {
        return(MidletStrings.jstatic_instance())
}



