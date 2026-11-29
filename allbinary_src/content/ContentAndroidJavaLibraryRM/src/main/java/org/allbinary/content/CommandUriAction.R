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
    list(logUtil = NULL, hashtable = NULL), FALSE)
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
            intent <- JR.send(this, "jm_getIntent_1", command)
            JR.send(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0"), "jm_startActivity_1", intent)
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
JR.defineMethod(CommandUriAction.jclass, "jm_process_1", CommandUriAction.jvm_process_1)

CommandUriAction.jvm_getIntent_1 <- function(this, command) {
        url <- JR.send(this$hashtable, "jm_get_1", command)
        uri <- Uri.jm_parse_1(url)
        intent <- Intent.jnew_2(Intent.jstatic_ACTION_VIEW(), uri)
        return(intent)
}
JR.defineMethod(CommandUriAction.jclass, "jm_getIntent_1", CommandUriAction.jvm_getIntent_1)



