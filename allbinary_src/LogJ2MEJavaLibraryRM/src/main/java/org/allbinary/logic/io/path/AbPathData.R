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
# package org.allbinary.logic.io.path

AbPathData.jclass <- JR.newClass("AbPathData", function() JObject.jclass, function() list(),
    list(EXTENSION_SEP = NULL, SEPARATORCHAR = 0, SEPARATOR = NULL), FALSE)
AbPathData.jcell_instance <- NULL
AbPathData.jclinitDone <- FALSE
AbPathData.jclinit <- function() {
    if (!AbPathData.jclinitDone) {
        AbPathData.jclinitDone <<- TRUE
        AbPathData.jcell_instance <<- AbPathData.jnew_0()
    }
    invisible(NULL)
}
AbPathData.jstatic_instance <- function() { AbPathData.jclinit(); AbPathData.jcell_instance }
AbPathData.jsetstatic_instance <- function(jvalue) { AbPathData.jclinit(); AbPathData.jcell_instance <<- jvalue; invisible(jvalue) }

AbPathData.jfields <- function(this) {
    this$EXTENSION_SEP <- JR.get(CommonSeps.jm_getInstance_0(), "PERIOD")
    this$SEPARATORCHAR <- utf8ToInt("/")
    this$SEPARATOR <- JR.get(CommonSeps.jm_getInstance_0(), "FORWARD_SLASH")
    invisible(NULL)
}

AbPathData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbPathData.jfields(this)
    invisible(this)
}
AbPathData.jnew_0 <- function() { this <- JR.newObject(AbPathData.jclass); AbPathData.jinit_0(this); this }

AbPathData.jm_getInstance_0 <- function() {
        return(AbPathData.jstatic_instance())
}



