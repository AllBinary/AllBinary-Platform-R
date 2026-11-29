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
# package org.allbinary.input.motion.button

TouchScreenFactory.jclass <- JR.newClass("TouchScreenFactory", function() JObject.jclass, function() list(),
    list(multiTouch = FALSE, touch = FALSE, touchScreenType = NULL), FALSE)
TouchScreenFactory.jcell_SINGLETON <- NULL
TouchScreenFactory.jclinitDone <- FALSE
TouchScreenFactory.jclinit <- function() {
    if (!TouchScreenFactory.jclinitDone) {
        TouchScreenFactory.jclinitDone <<- TRUE
        TouchScreenFactory.jcell_SINGLETON <<- TouchScreenFactory.jnew_0()
    }
    invisible(NULL)
}
TouchScreenFactory.jstatic_SINGLETON <- function() { TouchScreenFactory.jclinit(); TouchScreenFactory.jcell_SINGLETON }
TouchScreenFactory.jsetstatic_SINGLETON <- function(jvalue) { TouchScreenFactory.jclinit(); TouchScreenFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

TouchScreenFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$touchScreenType <- JR.get(TouchScreenTypesFactory.jm_getInstance_0(), "NOTOUCH")
    invisible(NULL)
}

TouchScreenFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchScreenFactory.jfields(this)
    invisible(this)
}
TouchScreenFactory.jnew_0 <- function() { this <- JR.newObject(TouchScreenFactory.jclass); TouchScreenFactory.jinit_0(this); this }

TouchScreenFactory.jm_getInstance_0 <- function() {
        return(TouchScreenFactory.jstatic_SINGLETON())
}

TouchScreenFactory.jvm_isMultiTouch_0 <- function(this) {
        return(this$multiTouch)
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_isMultiTouch_0", TouchScreenFactory.jvm_isMultiTouch_0)

TouchScreenFactory.jvm_setTouch_1 <- function(this, touch) {
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_setTouch_1", TouchScreenFactory.jvm_setTouch_1)

TouchScreenFactory.jvm_isTouch_0 <- function(this) {
        return(this$touch)
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_isTouch_0", TouchScreenFactory.jvm_isTouch_0)

TouchScreenFactory.jvm_getTouchScreenType_0 <- function(this) {
        return(this$touchScreenType)
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_getTouchScreenType_0", TouchScreenFactory.jvm_getTouchScreenType_0)



