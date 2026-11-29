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
# package org.allbinary.midlet

AllBinaryMidlet.jclass <- JR.newClass("AllBinaryMidlet", function() MIDlet.jclass, function() list(CommandListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, SET_DISPLAY = NULL, SETTING_ = NULL, j_DISPLAY_ = NULL, SETTING_NO_TITLE = NULL, hashtable = NULL, midletDestroyed = FALSE), FALSE)
AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET <- NULL
AllBinaryMidlet.jclinitDone <- FALSE
AllBinaryMidlet.jclinit <- function() {
    if (!AllBinaryMidlet.jclinitDone) {
        AllBinaryMidlet.jclinitDone <<- TRUE
        AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET <- function() { AllBinaryMidlet.jclinit(); AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET }
AllBinaryMidlet.jsetstatic_NULL_ALLBINARY_MIDLET <- function(jvalue) { AllBinaryMidlet.jclinit(); AllBinaryMidlet.jcell_NULL_ALLBINARY_MIDLET <<- jvalue; invisible(jvalue) }

AllBinaryMidlet.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$SET_DISPLAY <- "setDisplay"
    this$SETTING_ <- "Setting: "
    this$j_DISPLAY_ <- " Display: "
    this$SETTING_NO_TITLE <- "Setting: No Title, Display: "
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
    invisible(NULL)
}

AllBinaryMidlet.jinit_0 <- function(this) {
    MIDlet.jinit_0(this)
    AllBinaryMidlet.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, "AllBinaryMidlet::AllBinaryMidlet")
    invisible(this)
}
AllBinaryMidlet.jnew_0 <- function() { this <- JR.newObject(AllBinaryMidlet.jclass); AllBinaryMidlet.jinit_0(this); this }

AllBinaryMidlet.jm_getNullInstance_0 <- function() {
        if (JR.same(AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            AllBinaryMidlet.jsetstatic_NULL_ALLBINARY_MIDLET(AllBinaryMidlet.jnew_0())
        }
        return(AllBinaryMidlet.jstatic_NULL_ALLBINARY_MIDLET())
}

AllBinaryMidlet.jvm_setDisplay_1 <- function(this, newDisplay) {
        title <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        if (!JR.same(newDisplay, NullCanvas.jstatic_NULL_CANVAS())) {
            title <- JR.send(newDisplay, "jm_getTitle_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$SETTING_), "jm_append_1", title), "jm_append_1", this$j_DISPLAY_), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", newDisplay))), this, this$SET_DISPLAY)
        }
        display <- JR.send(this, "jm_getDisplay_0")
        JR.send(display, "jm_setCurrent_1", newDisplay)
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_setDisplay_1", AllBinaryMidlet.jvm_setDisplay_1)

AllBinaryMidlet.jvm_getDisplay_0 <- function(this) {
        return(Display.jm_getDisplay_1(this))
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_getDisplay_0", AllBinaryMidlet.jvm_getDisplay_0)

AllBinaryMidlet.jvm_getCurrentDisplayable_0 <- function(this) {
        return(JR.send(Display.jm_getDisplay_1(this), "jm_getCurrent_0"))
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_getCurrentDisplayable_0", AllBinaryMidlet.jvm_getCurrentDisplayable_0)

AllBinaryMidlet.jvm_setDestroyed_1 <- function(this, destroyed) {
        this$midletDestroyed <- destroyed
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_setDestroyed_1", AllBinaryMidlet.jvm_setDestroyed_1)

AllBinaryMidlet.jvm_isDestroyed_0 <- function(this) {
        return(this$midletDestroyed)
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_isDestroyed_0", AllBinaryMidlet.jvm_isDestroyed_0)

AllBinaryMidlet.jvm_startApp_0 <- function(this) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_startApp_0", AllBinaryMidlet.jvm_startApp_0)

AllBinaryMidlet.jvm_pauseApp_0 <- function(this) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_pauseApp_0", AllBinaryMidlet.jvm_pauseApp_0)

AllBinaryMidlet.jvm_destroyAppInRunnable_2 <- function(this, unconditional, isProgress) {
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_destroyAppInRunnable_2", AllBinaryMidlet.jvm_destroyAppInRunnable_2)

AllBinaryMidlet.jvm_destroyApp_1 <- function(this, unconditional) {
        METHOD_NAME <- "AllBinaryMidlet::destroyApp"
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, METHOD_NAME)
            PreLogUtil.jm_put_3(Memory.jm_getInfo_0(), this, METHOD_NAME)
            JR.send(this, "jm_setDestroyed_1", TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, METHOD_NAME, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_destroyApp_1", AllBinaryMidlet.jvm_destroyApp_1)

AllBinaryMidlet.jvm_setStartStateHashtable_1 <- function(this, hashtable) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", hashtable))), this, "setStartStateHashtable")
        this$hashtable <- hashtable
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_setStartStateHashtable_1", AllBinaryMidlet.jvm_setStartStateHashtable_1)

AllBinaryMidlet.jvm_getStartStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", this$hashtable))), this, "getStartStateHashtable")
        return(this$hashtable)
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_getStartStateHashtable_0", AllBinaryMidlet.jvm_getStartStateHashtable_0)

AllBinaryMidlet.jvm_getCurrentStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getStateHashtable")
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_getCurrentStateHashtable_0", AllBinaryMidlet.jvm_getCurrentStateHashtable_0)

AllBinaryMidlet.jvm_commandAction_2 <- function(this, command, displayable) {
}
JR.defineMethod(AllBinaryMidlet.jclass, "jm_commandAction_2", AllBinaryMidlet.jvm_commandAction_2)



