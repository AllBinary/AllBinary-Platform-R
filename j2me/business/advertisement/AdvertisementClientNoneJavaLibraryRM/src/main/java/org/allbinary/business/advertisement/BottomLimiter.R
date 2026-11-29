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
# package org.allbinary.business.advertisement

BottomLimiter.jclass <- JR.newClass("BottomLimiter", function() JObject.jclass, function() list(),
    list(bottom = 0, deltaY = 0, lower = 0, higher = 0), FALSE)
BottomLimiter.jcell_instance <- NULL
BottomLimiter.jclinitDone <- FALSE
BottomLimiter.jclinit <- function() {
    if (!BottomLimiter.jclinitDone) {
        BottomLimiter.jclinitDone <<- TRUE
        BottomLimiter.jcell_instance <<- BottomLimiter.jnew_0()
    }
    invisible(NULL)
}
BottomLimiter.jstatic_instance <- function() { BottomLimiter.jclinit(); BottomLimiter.jcell_instance }
BottomLimiter.jsetstatic_instance <- function(jvalue) { BottomLimiter.jclinit(); BottomLimiter.jcell_instance <<- jvalue; invisible(jvalue) }

BottomLimiter.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BottomLimiter.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BottomLimiter.jfields(this)
    invisible(this)
}
BottomLimiter.jnew_0 <- function() { this <- JR.newObject(BottomLimiter.jclass); BottomLimiter.jinit_0(this); this }

BottomLimiter.jm_getInstance_0 <- function() {
        return(BottomLimiter.jstatic_instance())
}

BottomLimiter.jvm_init_2 <- function(this, lower, higher) {
        this$lower <- lower
        this$higher <- higher
}
JR.defineMethod(BottomLimiter.jclass, "jm_init_2", BottomLimiter.jvm_init_2)

BottomLimiter.jvm_update_0 <- function(this) {
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        gameAdState <- JR.send(GameAdStateFactory.jm_getInstance_0(), "jm_getCurrentInstance_0")
        if (JR.send(gameAdState, "jm_isShowingAt_0")) {
            this$deltaY <- this$higher
        } else {
            this$deltaY <- this$lower
        }
        this$bottom <- JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - this$deltaY)
}
JR.defineMethod(BottomLimiter.jclass, "jm_update_0", BottomLimiter.jvm_update_0)

BottomLimiter.jvm_getDeltaY_0 <- function(this) {
        return(this$deltaY)
}
JR.defineMethod(BottomLimiter.jclass, "jm_getDeltaY_0", BottomLimiter.jvm_getDeltaY_0)

BottomLimiter.jvm_getBottom_0 <- function(this) {
        return(this$bottom)
}
JR.defineMethod(BottomLimiter.jclass, "jm_getBottom_0", BottomLimiter.jvm_getBottom_0)



