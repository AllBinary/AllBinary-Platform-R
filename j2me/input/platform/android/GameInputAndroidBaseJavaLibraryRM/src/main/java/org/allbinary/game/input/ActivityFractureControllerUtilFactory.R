# Generated Code Do Not Modify
# package org.allbinary.game.input

ActivityFractureControllerUtilFactory.jclass <- JR.newClass("ActivityFractureControllerUtilFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ActivityFractureControllerUtilFactory.jclinitDone <- FALSE
ActivityFractureControllerUtilFactory.jclinit <- function() {
    if (!ActivityFractureControllerUtilFactory.jclinitDone) {
        ActivityFractureControllerUtilFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ActivityFractureControllerUtilFactory.jfields <- function(this) {
    invisible(NULL)
}
ActivityFractureControllerUtilFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ActivityFractureControllerUtilFactory.jfields(this)
    invisible(this)
}
ActivityFractureControllerUtilFactory.jnew_0 <- function() { this <- JR.newObject(ActivityFractureControllerUtilFactory.jclass); ActivityFractureControllerUtilFactory.jinit_0(this); this }

ActivityFractureControllerUtilFactory.jm_getInstance_0 <- function() {
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        if (SDK_VERSION <= 8) {
            return(AndroidAPI1KeyFactory.jm_getInstance_0())
        } else if (SDK_VERSION <= 11) {
            return(AndroidAPI9KeyFactory.jm_getInstance_0())
        } else {
            return(AndroidAPI12KeyFactory.jm_getAPI12Instance_0())
        }
}



