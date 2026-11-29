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
# package org.allbinary.android.input.api3

HideVirtualKeyboardRunnable.jclass <- JR.newClass("HideVirtualKeyboardRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(logUtil = NULL, activity = NULL), FALSE)
HideVirtualKeyboardRunnable.jclinitDone <- FALSE
HideVirtualKeyboardRunnable.jclinit <- function() {
    if (!HideVirtualKeyboardRunnable.jclinitDone) {
        HideVirtualKeyboardRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HideVirtualKeyboardRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

HideVirtualKeyboardRunnable.jinit_1 <- function(this, activity) {
    JObject.jinit_0(this)
    HideVirtualKeyboardRunnable.jfields(this)
        this$activity <- activity
    invisible(this)
}
HideVirtualKeyboardRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(HideVirtualKeyboardRunnable.jclass); HideVirtualKeyboardRunnable.jinit_1(this, jp1); this }

HideVirtualKeyboardRunnable.jvm_run_0 <- function(this) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            inputMethodManager <- JR.send(this$activity, "jm_getSystemService_1", Context.jstatic_INPUT_METHOD_SERVICE())
            viewCompositeInterface <- this$activity
            if (is.null(viewCompositeInterface)) {
                ForcedLogUtil.jm_log_2("Activity Null", this)
            }
            view <- JR.send(viewCompositeInterface, "jm_getView_0")
            if (is.null(JR.send(view, "jm_getWindowToken_0"))) {
                JR.send(this$logUtil, "jm_putF_3", "Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", this, JR.get(commonStrings, "RUN"))
                return(invisible(NULL))
            }
            token <- JR.send(view, "jm_getWindowToken_0")
            JR.send(inputMethodManager, "jm_hideSoftInputFromWindow_2", token, 0)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HideVirtualKeyboardRunnable.jclass, "jm_run_0", HideVirtualKeyboardRunnable.jvm_run_0)



