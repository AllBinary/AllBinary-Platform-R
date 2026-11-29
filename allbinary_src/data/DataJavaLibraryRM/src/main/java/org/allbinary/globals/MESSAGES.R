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
# package org.allbinary.globals

MESSAGES.jclass <- JR.newClass("MESSAGES", function() JObject.jclass, function() list(),
    list(), FALSE)
MESSAGES.jcell_CONTACTADMIN <- NULL
MESSAGES.jclinitDone <- FALSE
MESSAGES.jclinit <- function() {
    if (!MESSAGES.jclinitDone) {
        MESSAGES.jclinitDone <<- TRUE
        MESSAGES.jcell_CONTACTADMIN <<- "Please contact the administrator."
    }
    invisible(NULL)
}
MESSAGES.jstatic_CONTACTADMIN <- function() { MESSAGES.jclinit(); MESSAGES.jcell_CONTACTADMIN }
MESSAGES.jsetstatic_CONTACTADMIN <- function(jvalue) { MESSAGES.jclinit(); MESSAGES.jcell_CONTACTADMIN <<- jvalue; invisible(jvalue) }

MESSAGES.jfields <- function(this) {
    invisible(NULL)
}

MESSAGES.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MESSAGES.jfields(this)
    invisible(this)
}
MESSAGES.jnew_0 <- function() { this <- JR.newObject(MESSAGES.jclass); MESSAGES.jinit_0(this); this }



