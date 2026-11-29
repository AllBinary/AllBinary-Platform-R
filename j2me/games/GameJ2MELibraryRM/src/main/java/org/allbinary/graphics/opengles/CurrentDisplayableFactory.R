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
# package org.allbinary.graphics.opengles

CurrentDisplayableFactory.jclass <- JR.newClass("CurrentDisplayableFactory", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, canvasStrings = NULL, stringUtil = NULL, SET_DISPLAYABLE = NULL, SET_RUNNABLE = NULL, CLEAR_RUNNABLE = NULL, SET_USED_RUNNABLE = NULL, RUNNABLE = NULL, RUNNABLE_WAS_ALREADY_IN_USE = NULL, DEFAULT_CHILD_NAME_LIST = NULL, displayable = NULL, openGlReadydisplayable = NULL, runnable = NULL, usedRunnable = NULL), FALSE)
CurrentDisplayableFactory.jcell_instance <- NULL
CurrentDisplayableFactory.jclinitDone <- FALSE
CurrentDisplayableFactory.jclinit <- function() {
    if (!CurrentDisplayableFactory.jclinitDone) {
        CurrentDisplayableFactory.jclinitDone <<- TRUE
        CurrentDisplayableFactory.jcell_instance <<- CurrentDisplayableFactory.jnew_0()
    }
    invisible(NULL)
}
CurrentDisplayableFactory.jstatic_instance <- function() { CurrentDisplayableFactory.jclinit(); CurrentDisplayableFactory.jcell_instance }
CurrentDisplayableFactory.jsetstatic_instance <- function(jvalue) { CurrentDisplayableFactory.jclinit(); CurrentDisplayableFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CurrentDisplayableFactory.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$canvasStrings <- CanvasStrings.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$SET_DISPLAYABLE <- "setDisplayable"
    this$SET_RUNNABLE <- "setRunnable"
    this$CLEAR_RUNNABLE <- "clearRunnable"
    this$SET_USED_RUNNABLE <- "setUsedRunnable"
    this$RUNNABLE <- "Runnable: "
    this$RUNNABLE_WAS_ALREADY_IN_USE <- "Runnable was already in use: "
    this$DEFAULT_CHILD_NAME_LIST <- BasicArrayListD.jnew_0()
    this$displayable <- NullDisplayable.jm_getInstance_0()
    this$openGlReadydisplayable <- NullDisplayable.jm_getInstance_0()
    this$runnable <- NullWaitGameRunnable.jm_getInstance_0()
    this$usedRunnable <- NullWaitGameRunnable.jm_getInstance_0()
    invisible(NULL)
}

CurrentDisplayableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CurrentDisplayableFactory.jfields(this)
        JR.send(this$DEFAULT_CHILD_NAME_LIST, "jm_add_1", JR.get(this$canvasStrings, "ABOUT"))
        JR.send(this$DEFAULT_CHILD_NAME_LIST, "jm_add_1", JR.get(this$canvasStrings, "OPTIONS"))
        JR.send(this$DEFAULT_CHILD_NAME_LIST, "jm_add_1", GameInputMappingCanvas.jstatic_NAME())
        JR.send(this$DEFAULT_CHILD_NAME_LIST, "jm_add_1", GameInputMappingInstructionsCanvas.jstatic_NAME())
        JR.send(this$DEFAULT_CHILD_NAME_LIST, "jm_add_1", HighScoresCanvas.jstatic_NAME())
    invisible(this)
}
CurrentDisplayableFactory.jnew_0 <- function() { this <- JR.newObject(CurrentDisplayableFactory.jclass); CurrentDisplayableFactory.jinit_0(this); this }

CurrentDisplayableFactory.jm_getInstance_0 <- function() {
        return(CurrentDisplayableFactory.jstatic_instance())
}

CurrentDisplayableFactory.jvm_setMyCanvas_1 <- function(this, displayable) {
        if (JR.instanceOf(this$displayable, MyCanvas.jclass)) {
            if (JR.send(displayable, "jm_hasChild_1", this$displayable)) {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Child Displayable is already set for: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", displayable))), this, this$SET_DISPLAYABLE)
                return(invisible(NULL))
            }
        }
        JR.send(this, "jm_setDisplayable_1", displayable)
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_setMyCanvas_1", CurrentDisplayableFactory.jvm_setMyCanvas_1)

CurrentDisplayableFactory.jvm_setDisplayable_1 <- function(this, displayable) {
        this$displayable <- displayable
        JR.send(this, "jm_setOpenGlReadydisplayable_1", displayable)
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_setDisplayable_1", CurrentDisplayableFactory.jvm_setDisplayable_1)

CurrentDisplayableFactory.jvm_setOpenGlReadydisplayable_1 <- function(this, openGlReadydisplayable) {
        this$openGlReadydisplayable <- openGlReadydisplayable
        JR.send(this, "jm_update_0")
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_setOpenGlReadydisplayable_1", CurrentDisplayableFactory.jvm_setOpenGlReadydisplayable_1)

CurrentDisplayableFactory.jvm_getOpenGlReadydisplayable_0 <- function(this) {
        return(this$openGlReadydisplayable)
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_getOpenGlReadydisplayable_0", CurrentDisplayableFactory.jvm_getOpenGlReadydisplayable_0)

CurrentDisplayableFactory.jvm_setRunnable_1 <- function(this, runnable) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$RUNNABLE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", runnable))), this, this$SET_RUNNABLE)
        this$runnable <- runnable
        if (!JR.same(this$usedRunnable, this$runnable)) {
            JR.send(this, "jm_update_0")
        } else {
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$RUNNABLE_WAS_ALREADY_IN_USE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", runnable))), this, this$SET_RUNNABLE)
        }
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_setRunnable_1", CurrentDisplayableFactory.jvm_setRunnable_1)

CurrentDisplayableFactory.jvm_clearRunnable_0 <- function(this) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$RUNNABLE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", NullRunnable.jm_getInstance_0()))), this, this$CLEAR_RUNNABLE)
        JR.send(this, "jm_setUsedRunnable_1", NullWaitGameRunnable.jm_getInstance_0())
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_clearRunnable_0", CurrentDisplayableFactory.jvm_clearRunnable_0)

CurrentDisplayableFactory.jvm_update_0 <- function(this) {
        {
            commonSeps <- CommonSeps.jm_getInstance_0()
            features <- Features.jm_getInstance_0()
            stringMaker <- StringMaker.jnew_0()
            JR.send(stringMaker, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$openGlReadydisplayable))
            if (SWTUtil.jstatic_isSWT() && !JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", SWTUtil.jstatic_SWT()), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", this$RUNNABLE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", NullRunnable.jm_getInstance_0()))), this, JR.get(this$commonStrings, "UPDATE"))
                JR.send(this, "jm_setUsedRunnable_1", NullWaitGameRunnable.jm_getInstance_0())
            } else if (J2MEUtil.jm_isHTML_0()) {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", JR.get(GraphicsStrings.jm_getInstance_0(), "HTML")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", this$RUNNABLE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$runnable))), this, JR.get(this$commonStrings, "UPDATE"))
                JR.send(this, "jm_setUsedRunnable_1", this$runnable)
            } else if (JR.instanceOf(this$openGlReadydisplayable, DemoCanvas.jclass) || JR.instanceOf(this$openGlReadydisplayable, AllBinaryGameCanvas.jclass) || JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", JR.toString(JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", this$RUNNABLE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$runnable))), this, JR.get(this$commonStrings, "UPDATE"))
                JR.send(this, "jm_setUsedRunnable_1", this$runnable)
            } else {
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", this$RUNNABLE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", NullRunnable.jm_getInstance_0()))), this, JR.get(this$commonStrings, "UPDATE"))
                JR.send(this, "jm_setUsedRunnable_1", NullWaitGameRunnable.jm_getInstance_0())
            }
        }
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_update_0", CurrentDisplayableFactory.jvm_update_0)

CurrentDisplayableFactory.jvm_getDisplayable_0 <- function(this) {
        return(this$displayable)
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_getDisplayable_0", CurrentDisplayableFactory.jvm_getDisplayable_0)

CurrentDisplayableFactory.jvm_getUsedRunnable_0 <- function(this) {
        return(this$usedRunnable)
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_getUsedRunnable_0", CurrentDisplayableFactory.jvm_getUsedRunnable_0)

CurrentDisplayableFactory.jvm_setUsedRunnable_1 <- function(this, usedRunnable) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$RUNNABLE), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$runnable)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", usedRunnable))), this, this$SET_USED_RUNNABLE)
        this$usedRunnable <- usedRunnable
}
JR.defineMethod(CurrentDisplayableFactory.jclass, "jm_setUsedRunnable_1", CurrentDisplayableFactory.jvm_setUsedRunnable_1)



