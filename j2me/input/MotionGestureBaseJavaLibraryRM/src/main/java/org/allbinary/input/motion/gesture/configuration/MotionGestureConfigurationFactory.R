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
# package org.allbinary.input.motion.gesture.configuration

MotionGestureConfigurationFactory.jclass <- JR.newClass("MotionGestureConfigurationFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
MotionGestureConfigurationFactory.jcell_config <- NULL
MotionGestureConfigurationFactory.jclinitDone <- FALSE
MotionGestureConfigurationFactory.jclinit <- function() {
    if (!MotionGestureConfigurationFactory.jclinitDone) {
        MotionGestureConfigurationFactory.jclinitDone <<- TRUE
        MotionGestureConfigurationFactory.jcell_config <<- MotionGestureConfiguration.jnew_0()
    }
    invisible(NULL)
}
MotionGestureConfigurationFactory.jstatic_config <- function() { MotionGestureConfigurationFactory.jclinit(); MotionGestureConfigurationFactory.jcell_config }
MotionGestureConfigurationFactory.jsetstatic_config <- function(jvalue) { MotionGestureConfigurationFactory.jclinit(); MotionGestureConfigurationFactory.jcell_config <<- jvalue; invisible(jvalue) }

MotionGestureConfigurationFactory.jfields <- function(this) {
    invisible(NULL)
}

MotionGestureConfigurationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionGestureConfigurationFactory.jfields(this)
    invisible(this)
}
MotionGestureConfigurationFactory.jnew_0 <- function() { this <- JR.newObject(MotionGestureConfigurationFactory.jclass); MotionGestureConfigurationFactory.jinit_0(this); this }

MotionGestureConfigurationFactory.jm_getInstance_0 <- function() {
        return(MotionGestureConfigurationFactory.jstatic_config())
}



