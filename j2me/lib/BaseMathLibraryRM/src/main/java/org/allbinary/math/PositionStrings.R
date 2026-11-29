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
# package org.allbinary.math

PositionStrings.jclass <- JR.newClass("PositionStrings", function() JObject.jclass, function() list(),
    list(X = NULL, Y = NULL, X_LABEL = NULL, Y_LABEL = NULL, Z_LABEL = NULL, DX_LABEL = NULL, DY_LABEL = NULL, DZ_LABEL = NULL), FALSE)
PositionStrings.jcell_instance <- NULL
PositionStrings.jclinitDone <- FALSE
PositionStrings.jclinit <- function() {
    if (!PositionStrings.jclinitDone) {
        PositionStrings.jclinitDone <<- TRUE
        PositionStrings.jcell_instance <<- PositionStrings.jnew_0()
    }
    invisible(NULL)
}
PositionStrings.jstatic_instance <- function() { PositionStrings.jclinit(); PositionStrings.jcell_instance }
PositionStrings.jsetstatic_instance <- function(jvalue) { PositionStrings.jclinit(); PositionStrings.jcell_instance <<- jvalue; invisible(jvalue) }

PositionStrings.jfields <- function(this) {
    this$X <- "x"
    this$Y <- "y"
    this$X_LABEL <- "x: "
    this$Y_LABEL <- "y: "
    this$Z_LABEL <- "z: "
    this$DX_LABEL <- "dx: "
    this$DY_LABEL <- "dy: "
    this$DZ_LABEL <- "dz: "
    invisible(NULL)
}
PositionStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PositionStrings.jfields(this)
    invisible(this)
}
PositionStrings.jnew_0 <- function() { this <- JR.newObject(PositionStrings.jclass); PositionStrings.jinit_0(this); this }

PositionStrings.jm_getInstance_0 <- function() {
        return(PositionStrings.jstatic_instance())
}



