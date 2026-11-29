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
    list(logUtil = NULL, aboutCommandProcessor = NULL, list = NULL), FALSE)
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
            if (Desktop.jm_isDesktopSupported_0() && JR.send(Desktop.jm_getDesktop_0(), "jm_isSupported_1", JR.get(Desktop.jstatic_Action(), "BROWSE"))) {
                JR.send(Desktop.jm_getDesktop_0(), "jm_browse_1", URI.jnew_1(JR.send(this$list, "jm_removeAt_1", 0)))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WebCommandProcessor.jclass, "jm_process_3", WebCommandProcessor.jvm_process_3)



