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
# package org.allbinary.graphics.displayable.screen

WebCommandProcessor.jclass <- JR.newClass("WebCommandProcessor", function() JObject.jclass, function() list(),
    list(logUtil = NULL, aboutCommandProcessor = NULL, WEB_VIEW_ACTIVITY = NULL, list = NULL), FALSE)
WebCommandProcessor.jcell_instance <- NULL
WebCommandProcessor.jclinitDone <- FALSE
WebCommandProcessor.jclinit <- function() {
    if (!WebCommandProcessor.jclinitDone) {
        WebCommandProcessor.jclinitDone <<- TRUE
        WebCommandProcessor.jcell_instance <<- WebCommandProcessor.jnew_0()
    }
    invisible(NULL)
}
WebCommandProcessor.jstatic_instance <- function() { WebCommandProcessor.jclinit(); WebCommandProcessor.jcell_instance }
WebCommandProcessor.jsetstatic_instance <- function(jvalue) { WebCommandProcessor.jclinit(); WebCommandProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

WebCommandProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$aboutCommandProcessor <- AboutCommandProcessor.jm_getInstance_0()
    this$WEB_VIEW_ACTIVITY <- "org.allbinary.android.activity.WebViewActivity"
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
WebCommandProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WebCommandProcessor.jfields(this)
    invisible(this)
}
WebCommandProcessor.jnew_0 <- function() { this <- JR.newObject(WebCommandProcessor.jclass); WebCommandProcessor.jinit_0(this); this }

WebCommandProcessor.jm_getInstance_0 <- function() {
        return(WebCommandProcessor.jstatic_instance())
}

WebCommandProcessor.jvm_process_3 <- function(this, midletCommandListener, command, canvas) {
        jcaught1 <- tryCatch({
            context <- JR.send(this$aboutCommandProcessor, "jm_getContext_0")
            intent <- Intent.jnew_2(context, JR.send(JR.send(TsUtil.jm_getInstance_0(), "jm_getClassClassLoader_1", this), "jm_loadClass_1", this$WEB_VIEW_ACTIVITY))
            JR.send(intent, "jm_putExtra_2", JR.get(this$aboutCommandProcessor, "URL"), JR.send(this$list, "jm_removeAt_1", 0))
            JR.send(intent, "jm_setFlags_1", Intent.jstatic_FLAG_ACTIVITY_NEW_TASK())
            JR.send(context, "jm_startActivity_1", intent)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, ClassNotFoundException.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "process", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WebCommandProcessor.jclass, "jm_process_3", WebCommandProcessor.jvm_process_3)



