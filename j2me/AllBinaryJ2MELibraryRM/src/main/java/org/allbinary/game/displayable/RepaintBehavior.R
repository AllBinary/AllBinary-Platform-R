# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.displayable

RepaintBehavior.jclass <- JR.newClass("RepaintBehavior", function() JObject.jclass, function() list(),
    list(logUtil = NULL, NAME = NULL), FALSE)
RepaintBehavior.jcell_instance <- NULL
RepaintBehavior.jclinitDone <- FALSE
RepaintBehavior.jclinit <- function() {
    if (!RepaintBehavior.jclinitDone) {
        RepaintBehavior.jclinitDone <<- TRUE
        RepaintBehavior.jcell_instance <<- RepaintBehavior.jnew_0()
    }
    invisible(NULL)
}
RepaintBehavior.jstatic_instance <- function() { RepaintBehavior.jclinit(); RepaintBehavior.jcell_instance }
RepaintBehavior.jsetstatic_instance <- function(jvalue) { RepaintBehavior.jclinit(); RepaintBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

RepaintBehavior.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$NAME <- "RepaintBehavior"
    invisible(NULL)
}
RepaintBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RepaintBehavior.jfields(this)
    invisible(this)
}
RepaintBehavior.jnew_0 <- function() { this <- JR.newObject(RepaintBehavior.jclass); RepaintBehavior.jinit_0(this); this }

RepaintBehavior.jm_getInstance_0 <- function() {
        return(RepaintBehavior.jstatic_instance())
}

RepaintBehavior.jvm_repaint_1 <- function(this, canvas) {
}
JR.defineMethod(RepaintBehavior.jclass, "jm_repaint_1", RepaintBehavior.jvm_repaint_1)

RepaintBehavior.jvm_onChangeRepaint_1 <- function(this, canvas) {
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL"))) {
            JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_process_0")
        } else {
            thread <- Thread.jnew_2(RepaintRunnable.jnew_1(canvas), this$NAME)
            JR.send(thread, "jm_start_0")
        }
}
JR.defineMethod(RepaintBehavior.jclass, "jm_onChangeRepaint_1", RepaintBehavior.jvm_onChangeRepaint_1)



