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
# package org.allbinary.logic.math

ScaleFactorFactory.jclass <- JR.newClass("ScaleFactorFactory", function() JObject.jclass, function() list(),
    list(DEFAULT_SCALE_FACTOR = 0, DEFAULT_SCALE_VALUE = 0), FALSE)
ScaleFactorFactory.jcell_instance <- NULL
ScaleFactorFactory.jclinitDone <- FALSE
ScaleFactorFactory.jclinit <- function() {
    if (!ScaleFactorFactory.jclinitDone) {
        ScaleFactorFactory.jclinitDone <<- TRUE
        ScaleFactorFactory.jcell_instance <<- ScaleFactorFactory.jnew_0()
    }
    invisible(NULL)
}
ScaleFactorFactory.jstatic_instance <- function() { ScaleFactorFactory.jclinit(); ScaleFactorFactory.jcell_instance }
ScaleFactorFactory.jsetstatic_instance <- function(jvalue) { ScaleFactorFactory.jclinit(); ScaleFactorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ScaleFactorFactory.jfields <- function(this) {
    this$DEFAULT_SCALE_FACTOR <- 10
    this$DEFAULT_SCALE_VALUE <- 1024
    invisible(NULL)
}
ScaleFactorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScaleFactorFactory.jfields(this)
    invisible(this)
}
ScaleFactorFactory.jnew_0 <- function() { this <- JR.newObject(ScaleFactorFactory.jclass); ScaleFactorFactory.jinit_0(this); this }

ScaleFactorFactory.jm_getInstance_0 <- function() {
        return(ScaleFactorFactory.jstatic_instance())
}



