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
# package org.allbinary.game.displayable.canvas

CommandRunnable.jclass <- JR.newClass("CommandRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(logUtil = NULL, commonStrings = NULL, commandFormInputProcessor = NULL, command = NULL), FALSE)
CommandRunnable.jclinitDone <- FALSE
CommandRunnable.jclinit <- function() {
    if (!CommandRunnable.jclinitDone) {
        CommandRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommandRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CommandRunnable.jinit_2 <- function(this, commandFormInputProcessor, command) {
    JObject.jinit_0(this)
    CommandRunnable.jfields(this)
        this$commandFormInputProcessor <- commandFormInputProcessor
        this$command <- command
    invisible(this)
}
CommandRunnable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CommandRunnable.jclass); CommandRunnable.jinit_2(this, jp1, jp2); this }

CommandRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            canvas <- JR.send(this$commandFormInputProcessor, "jm_getCanvas_0")
            commandListener <- JR.send(canvas, "jm_getCustomCommandListener_0")
            JR.send(commandListener, "jm_commandAction_2", this$command, canvas)
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CommandRunnable.jclass, "jm_run_0", CommandRunnable.jvm_run_0)



