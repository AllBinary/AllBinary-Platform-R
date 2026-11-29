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

ShowVirtualKeyboardRunnable.jclass <- JR.newClass("ShowVirtualKeyboardRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(logUtil = NULL, activity = NULL), FALSE)
ShowVirtualKeyboardRunnable.jclinitDone <- FALSE
ShowVirtualKeyboardRunnable.jclinit <- function() {
    if (!ShowVirtualKeyboardRunnable.jclinitDone) {
        ShowVirtualKeyboardRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShowVirtualKeyboardRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ShowVirtualKeyboardRunnable.jinit_1 <- function(this, activity) {
    JObject.jinit_0(this)
    ShowVirtualKeyboardRunnable.jfields(this)
        this$activity <- activity
    invisible(this)
}
ShowVirtualKeyboardRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(ShowVirtualKeyboardRunnable.jclass); ShowVirtualKeyboardRunnable.jinit_1(this, jp1); this }

ShowVirtualKeyboardRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            inputMethodManager <- JR.send(this$activity, "jm_getSystemService_1", Context.jstatic_INPUT_METHOD_SERVICE())
            viewCompositeInterface <- this$activity
            if (is.null(viewCompositeInterface)) {
                ForcedLogUtil.jm_log_2("Activity Null", this)
            }
            view <- JR.send(viewCompositeInterface, "jm_getView_0")
            JR.send(inputMethodManager, "jm_toggleSoftInputFromWindow_3", JR.send(view, "jm_getWindowToken_0"), InputMethodManager.jstatic_SHOW_FORCED(), 0)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShowVirtualKeyboardRunnable.jclass, "jm_run_0", ShowVirtualKeyboardRunnable.jvm_run_0)



