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
# package org.allbinary.content

CommandUriAction.jclass <- JR.newClass("CommandUriAction", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, hashtable = NULL), FALSE)
CommandUriAction.jcell_instance <- NULL
CommandUriAction.jclinitDone <- FALSE
CommandUriAction.jclinit <- function() {
    if (!CommandUriAction.jclinitDone) {
        CommandUriAction.jclinitDone <<- TRUE
        CommandUriAction.jcell_instance <<- CommandUriAction.jnew_0()
    }
    invisible(NULL)
}
CommandUriAction.jstatic_instance <- function() { CommandUriAction.jclinit(); CommandUriAction.jcell_instance }
CommandUriAction.jsetstatic_instance <- function(jvalue) { CommandUriAction.jclinit(); CommandUriAction.jcell_instance <<- jvalue; invisible(jvalue) }

CommandUriAction.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}
CommandUriAction.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommandUriAction.jfields(this)
    invisible(this)
}
CommandUriAction.jnew_0 <- function() { this <- JR.newObject(CommandUriAction.jclass); CommandUriAction.jinit_0(this); this }

CommandUriAction.jm_getInstance_0 <- function() {
        return(CommandUriAction.jstatic_instance())
}

CommandUriAction.jvm_add_2 <- function(this, command, url) {
        JR.send(this$hashtable, "jm_put_2", command, url)
}
JR.defineMethod(CommandUriAction.jclass, "jm_add_2", CommandUriAction.jvm_add_2)

CommandUriAction.jvm_process_1 <- function(this, command) {
        jcaught1 <- tryCatch({
            invisible(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CommandUriAction.jclass, "jm_process_1", CommandUriAction.jvm_process_1)

CommandUriAction.jvm_getIntent_1 <- function(this, command) {
        url <- JR.send(this$hashtable, "jm_get_1", command)
        return(this$intent)
}
JR.defineMethod(CommandUriAction.jclass, "jm_getIntent_1", CommandUriAction.jvm_getIntent_1)



