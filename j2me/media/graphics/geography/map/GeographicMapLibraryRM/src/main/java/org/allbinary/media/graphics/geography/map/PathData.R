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
# package org.allbinary.media.graphics.geography.map

PathData.jclass <- JR.newClass("PathData", function() JObject.jclass, function() list(),
    list(OFFSET = 0), FALSE)
PathData.jcell_instance <- NULL
PathData.jclinitDone <- FALSE
PathData.jclinit <- function() {
    if (!PathData.jclinitDone) {
        PathData.jclinitDone <<- TRUE
        PathData.jcell_instance <<- PathData.jnew_0()
    }
    invisible(NULL)
}
PathData.jstatic_instance <- function() { PathData.jclinit(); PathData.jcell_instance }
PathData.jsetstatic_instance <- function(jvalue) { PathData.jclinit(); PathData.jcell_instance <<- jvalue; invisible(jvalue) }

PathData.jfields <- function(this) {
    this$OFFSET <- 400
    invisible(NULL)
}
PathData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathData.jfields(this)
    invisible(this)
}
PathData.jnew_0 <- function() { this <- JR.newObject(PathData.jclass); PathData.jinit_0(this); this }

PathData.jm_getInstance_0 <- function() {
        return(PathData.jstatic_instance())
}



