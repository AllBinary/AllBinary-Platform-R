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
# package tags

CommandTag.jclass <- JR.newClass("CommandTag", function() CustomTagSupport.jclass, function() list(),
    list(tagStrings = NULL, command = NULL), FALSE)
CommandTag.jclinitDone <- FALSE
CommandTag.jclinit <- function() {
    if (!CommandTag.jclinitDone) {
        CommandTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommandTag.jfields <- function(this) {
    this$tagStrings <- TagStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CommandTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    CommandTag.jfields(this)
    invisible(this)
}
CommandTag.jnew_0 <- function() { this <- JR.newObject(CommandTag.jclass); CommandTag.jinit_0(this); this }

CommandTag.jvm_setCommand_1 <- function(this, command) {
        this$command <- command
}
JR.defineMethod(CommandTag.jclass, "jm_setCommand_1", CommandTag.jvm_setCommand_1)

CommandTag.jvm_getCommand_0 <- function(this) {
        return(this$command)
}
JR.defineMethod(CommandTag.jclass, "jm_getCommand_0", CommandTag.jvm_getCommand_0)



