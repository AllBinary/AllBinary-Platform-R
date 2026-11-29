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
    list(logUtil = NULL), FALSE)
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
}
JR.defineMethod(CommandUriAction.jclass, "jm_add_2", CommandUriAction.jvm_add_2)

CommandUriAction.jvm_process_1 <- function(this, command) {
}
JR.defineMethod(CommandUriAction.jclass, "jm_process_1", CommandUriAction.jvm_process_1)



