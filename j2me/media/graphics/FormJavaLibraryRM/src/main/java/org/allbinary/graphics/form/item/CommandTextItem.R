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
# package org.allbinary.graphics.form.item

CommandTextItem.jclass <- JR.newClass("CommandTextItem", function() ABTextItem.jclass, function() list(),
    list(command = NULL), FALSE)
CommandTextItem.jclinitDone <- FALSE
CommandTextItem.jclinit <- function() {
    if (!CommandTextItem.jclinitDone) {
        CommandTextItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommandTextItem.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CommandTextItem.jinit_5 <- function(this, command, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        ABTextItem.jinit_5(this, JR.send(command, "jm_getLabel_0"), layout, altText, backgroundBasicColor, foregroundBasicColor)
        CommandTextItem.jfields(this)
        this$command <- command
    invisible(this)
}
CommandTextItem.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(CommandTextItem.jclass); CommandTextItem.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

CommandTextItem.jvm_isFocusable_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(CommandTextItem.jclass, "jm_isFocusable_0", CommandTextItem.jvm_isFocusable_0)

CommandTextItem.jvm_getCommand_0 <- function(this) {
        return(this$command)
}
JR.defineMethod(CommandTextItem.jclass, "jm_getCommand_0", CommandTextItem.jvm_getCommand_0)



