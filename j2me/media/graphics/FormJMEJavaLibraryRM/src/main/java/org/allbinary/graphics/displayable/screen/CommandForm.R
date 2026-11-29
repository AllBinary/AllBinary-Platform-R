# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

CommandForm.jclass <- JR.newClass("CommandForm", function() Form.jclass, function() list(MyCommandInterface.jclass, MenuListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, repaintProcessor = NULL, commandStack = NULL), FALSE)
CommandForm.jcell_NULL_COMMAND_FORM <- NULL
CommandForm.jclinitDone <- FALSE
CommandForm.jclinit <- function() {
    if (!CommandForm.jclinitDone) {
        CommandForm.jclinitDone <<- TRUE
        CommandForm.jcell_NULL_COMMAND_FORM <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
CommandForm.jstatic_NULL_COMMAND_FORM <- function() { CommandForm.jclinit(); CommandForm.jcell_NULL_COMMAND_FORM }
CommandForm.jsetstatic_NULL_COMMAND_FORM <- function(jvalue) { CommandForm.jclinit(); CommandForm.jcell_NULL_COMMAND_FORM <<- jvalue; invisible(jvalue) }

CommandForm.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$repaintProcessor <- JR.send(ScreenRepaintProcessorFactory.jm_getInstance_0(), "jm_create_1", this)
    invisible(NULL)
    invisible(NULL)
}

CommandForm.jinit_4 <- function(this, commandListener, formTitle, backgrounBasicColor, foregroundBasicColor) {
        Form.jinit_1(this, formTitle)
        CommandForm.jfields(this)
        this$commandStack <- JR.send(StdUtil.jm_getInstance_0(), "jm_createStack_0")
        jcaught1 <- tryCatch({
            JR.send(this$repaintProcessor, "jm_process_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
CommandForm.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CommandForm.jclass); CommandForm.jinit_4(this, jp1, jp2, jp3, jp4); this }

CommandForm.jm_getNullCommandForm_0 <- function() {
        if (JR.same(CommandForm.jstatic_NULL_COMMAND_FORM(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            CommandForm.jsetstatic_NULL_COMMAND_FORM(CommandForm.jnew_4(NullCommandListener.jstatic_NULL_COMMAND_LISTENER(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")))
        }
        return(CommandForm.jstatic_NULL_COMMAND_FORM())
}

CommandForm.jvm_initCommands_1 <- function(this, cmdListener) {
}
JR.defineMethod(CommandForm.jclass, "jm_initCommands_1", CommandForm.jvm_initCommands_1)

CommandForm.jvm_open_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "open")
}
JR.defineMethod(CommandForm.jclass, "jm_open_0", CommandForm.jvm_open_0)

CommandForm.jvm_close_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CLOSE"))
}
JR.defineMethod(CommandForm.jclass, "jm_close_0", CommandForm.jvm_close_0)

CommandForm.jvm_update_0 <- function(this) {
        JR.send(this$repaintProcessor, "jm_process_0")
}
JR.defineMethod(CommandForm.jclass, "jm_update_0", CommandForm.jvm_update_0)

CommandForm.jvm_getSourceId_0 <- function(this) {
        return(0)
}
JR.defineMethod(CommandForm.jclass, "jm_getSourceId_0", CommandForm.jvm_getSourceId_0)

CommandForm.jvm_addCommand_1 <- function(this, command) {
        JR.send(this$commandStack, "jm_push_1", command)
        JR.sendSuper(CommandForm.jclass, this, "jm_addCommand_1", command)
}
JR.defineMethod(CommandForm.jclass, "jm_addCommand_1", CommandForm.jvm_addCommand_1)

CommandForm.jvm_removeAllCommands_0 <- function(this) {
        size <- JR.send(this$commandStack, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            JR.sendSuper(CommandForm.jclass, this, "jm_removeCommand_1", JR.send(this$commandStack, "jm_pop_0"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CommandForm.jclass, "jm_removeAllCommands_0", CommandForm.jvm_removeAllCommands_0)



