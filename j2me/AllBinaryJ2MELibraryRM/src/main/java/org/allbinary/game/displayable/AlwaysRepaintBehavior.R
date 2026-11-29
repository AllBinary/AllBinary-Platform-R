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

AlwaysRepaintBehavior.jclass <- JR.newClass("AlwaysRepaintBehavior", function() RepaintBehavior.jclass, function() list(),
    list(NAME = NULL), FALSE)
AlwaysRepaintBehavior.jcell_instanceC <- NULL
AlwaysRepaintBehavior.jclinitDone <- FALSE
AlwaysRepaintBehavior.jclinit <- function() {
    if (!AlwaysRepaintBehavior.jclinitDone) {
        AlwaysRepaintBehavior.jclinitDone <<- TRUE
        AlwaysRepaintBehavior.jcell_instanceC <<- AlwaysRepaintBehavior.jnew_0()
    }
    invisible(NULL)
}
AlwaysRepaintBehavior.jstatic_instanceC <- function() { AlwaysRepaintBehavior.jclinit(); AlwaysRepaintBehavior.jcell_instanceC }
AlwaysRepaintBehavior.jsetstatic_instanceC <- function(jvalue) { AlwaysRepaintBehavior.jclinit(); AlwaysRepaintBehavior.jcell_instanceC <<- jvalue; invisible(jvalue) }

AlwaysRepaintBehavior.jfields <- function(this) {
    this$NAME <- "AlwaysRepaintBehavior"
    invisible(NULL)
}
AlwaysRepaintBehavior.jinit_0 <- function(this) {
    RepaintBehavior.jinit_0(this)
    AlwaysRepaintBehavior.jfields(this)
    invisible(this)
}
AlwaysRepaintBehavior.jnew_0 <- function() { this <- JR.newObject(AlwaysRepaintBehavior.jclass); AlwaysRepaintBehavior.jinit_0(this); this }

AlwaysRepaintBehavior.jm_getInstance_0 <- function() {
        return(AlwaysRepaintBehavior.jstatic_instanceC())
}

AlwaysRepaintBehavior.jvm_repaint_1 <- function(this, canvas) {
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(openGLFeatureFactory, "OPENGL"))) {
            JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_process_0")
        } else {
            thread <- Thread.jnew_2(RepaintRunnable.jnew_1(canvas), this$NAME)
            JR.send(thread, "jm_start_0")
        }
}
JR.defineMethod(AlwaysRepaintBehavior.jclass, "jm_repaint_1", AlwaysRepaintBehavior.jvm_repaint_1)

AlwaysRepaintBehavior.jvm_onChangeRepaint_1 <- function(this, canvas) {
}
JR.defineMethod(AlwaysRepaintBehavior.jclass, "jm_onChangeRepaint_1", AlwaysRepaintBehavior.jvm_onChangeRepaint_1)



