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
    list(logUtil = NULL, touch = FALSE, multiTouch = FALSE, multiTouchDistinct = FALSE, touchScreenType = NULL), FALSE)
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
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$touchScreenType <- JR.get(TouchScreenTypesFactory.jm_getInstance_0(), "NOTOUCH")
    invisible(NULL)
}

TouchScreenFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchScreenFactory.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setTouch_1", TRUE)
            JR.send(this, "jm_setMultiTouch_1", FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), TouchScreenFactory.jstatic_SINGLETON(), JR.get(commonStrings, "GET_INSTANCE"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
TouchScreenFactory.jnew_0 <- function() { this <- JR.newObject(TouchScreenFactory.jclass); TouchScreenFactory.jinit_0(this); this }

TouchScreenFactory.jm_getInstance_0 <- function() {
        return(TouchScreenFactory.jstatic_SINGLETON())
}

TouchScreenFactory.jvm_setMultiTouch_1 <- function(this, multiTouch) {
        this$multiTouch <- multiTouch
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_setMultiTouch_1", TouchScreenFactory.jvm_setMultiTouch_1)

TouchScreenFactory.jvm_isMultiTouch_0 <- function(this) {
        return(this$multiTouch)
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_isMultiTouch_0", TouchScreenFactory.jvm_isMultiTouch_0)

TouchScreenFactory.jvm_setTouch_1 <- function(this, touch) {
        this$touch <- touch
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_setTouch_1", TouchScreenFactory.jvm_setTouch_1)

TouchScreenFactory.jvm_isTouch_0 <- function(this) {
        return(this$touch)
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_isTouch_0", TouchScreenFactory.jvm_isTouch_0)

TouchScreenFactory.jvm_setMultiTouchDistinct_1 <- function(this, multiTouchDistinct) {
        this$multiTouchDistinct <- multiTouchDistinct
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_setMultiTouchDistinct_1", TouchScreenFactory.jvm_setMultiTouchDistinct_1)

TouchScreenFactory.jvm_isMultiTouchDistinct_0 <- function(this) {
        return(this$multiTouchDistinct)
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_isMultiTouchDistinct_0", TouchScreenFactory.jvm_isMultiTouchDistinct_0)

TouchScreenFactory.jvm_setTouchScreenType_1 <- function(this, touchScreenType) {
        this$touchScreenType <- touchScreenType
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_setTouchScreenType_1", TouchScreenFactory.jvm_setTouchScreenType_1)

TouchScreenFactory.jvm_getTouchScreenType_0 <- function(this) {
        return(this$touchScreenType)
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_getTouchScreenType_0", TouchScreenFactory.jvm_getTouchScreenType_0)

TouchScreenFactory.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "TouchScreen: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isTouch_0"))
        JR.send(stringBuffer, "jm_append_1", " MultiTouch: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isMultiTouch_0"))
        JR.send(stringBuffer, "jm_append_1", " Distinct MultiTouch: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isMultiTouchDistinct_0"))
        JR.send(stringBuffer, "jm_append_1", " TouchScreenType: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getTouchScreenType_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TouchScreenFactory.jclass, "jm_toString_0", TouchScreenFactory.jvm_toString_0)



