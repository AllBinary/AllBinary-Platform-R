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
# package org.allbinary.animation.transition

RunAtEndAnimationListener.jclass <- JR.newClass("RunAtEndAnimationListener", function() JObject.jclass, function() list(AnimationListenerInterface.jclass),
    list(runnable = NULL), FALSE)
RunAtEndAnimationListener.jclinitDone <- FALSE
RunAtEndAnimationListener.jclinit <- function() {
    if (!RunAtEndAnimationListener.jclinitDone) {
        RunAtEndAnimationListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RunAtEndAnimationListener.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

RunAtEndAnimationListener.jinit_1 <- function(this, runnable) {
    JObject.jinit_0(this)
    RunAtEndAnimationListener.jfields(this)
        this$runnable <- runnable
    invisible(this)
}
RunAtEndAnimationListener.jnew_1 <- function(jp1) { this <- JR.newObject(RunAtEndAnimationListener.jclass); RunAtEndAnimationListener.jinit_1(this, jp1); this }

RunAtEndAnimationListener.jvm_onPlatformAnimationStart_0 <- function(this) {
}
JR.defineMethod(RunAtEndAnimationListener.jclass, "jm_onPlatformAnimationStart_0", RunAtEndAnimationListener.jvm_onPlatformAnimationStart_0)

RunAtEndAnimationListener.jvm_onPlatformAnimationEnd_0 <- function(this) {
}
JR.defineMethod(RunAtEndAnimationListener.jclass, "jm_onPlatformAnimationEnd_0", RunAtEndAnimationListener.jvm_onPlatformAnimationEnd_0)

RunAtEndAnimationListener.jvm_onPlatformAnimationRepeat_0 <- function(this) {
}
JR.defineMethod(RunAtEndAnimationListener.jclass, "jm_onPlatformAnimationRepeat_0", RunAtEndAnimationListener.jvm_onPlatformAnimationRepeat_0)



