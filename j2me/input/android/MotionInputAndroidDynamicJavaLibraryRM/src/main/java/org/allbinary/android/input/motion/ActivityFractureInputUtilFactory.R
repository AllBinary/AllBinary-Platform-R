#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion

ActivityFractureInputUtilFactory.jclass <- JR.newClass("ActivityFractureInputUtilFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ActivityFractureInputUtilFactory.jclinitDone <- FALSE
ActivityFractureInputUtilFactory.jclinit <- function() {
    if (!ActivityFractureInputUtilFactory.jclinitDone) {
        ActivityFractureInputUtilFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ActivityFractureInputUtilFactory.jfields <- function(this) {
    invisible(NULL)
}
ActivityFractureInputUtilFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ActivityFractureInputUtilFactory.jfields(this)
    invisible(this)
}
ActivityFractureInputUtilFactory.jnew_0 <- function() { this <- JR.newObject(ActivityFractureInputUtilFactory.jclass); ActivityFractureInputUtilFactory.jinit_0(this); this }

ActivityFractureInputUtilFactory.jm_getInstance_0 <- function() {
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        if (SDK_VERSION <= 4) {
            return(ActivityFractureUtilAPI1.jm_getInstance_0())
        } else if (SDK_VERSION <= 15) {
            return(ActivityFractureUtilAPI5.jm_getInstance_0())
        } else if (SDK_VERSION <= 16) {
            return(ActivityFractureUtilAPI16.jm_getInstance_0())
        } else {
            return(ActivityFractureUtilAPI19.jm_getInstance_0())
        }
}



