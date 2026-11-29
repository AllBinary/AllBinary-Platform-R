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
# package org.allbinary.logic.communication.log

GuiLog.jclass <- JR.newClass("GuiLog", function() JObject.jclass, function() list(),
    list(logFormatUtil = NULL, commonStrings = NULL), FALSE)
GuiLog.jcell_instance <- NULL
GuiLog.jclinitDone <- FALSE
GuiLog.jclinit <- function() {
    if (!GuiLog.jclinitDone) {
        GuiLog.jclinitDone <<- TRUE
        GuiLog.jcell_instance <<- GuiLog.jnew_0()
    }
    invisible(NULL)
}
GuiLog.jstatic_instance <- function() { GuiLog.jclinit(); GuiLog.jcell_instance }
GuiLog.jsetstatic_instance <- function(jvalue) { GuiLog.jclinit(); GuiLog.jcell_instance <<- jvalue; invisible(jvalue) }

GuiLog.jfields <- function(this) {
    this$logFormatUtil <- LogFormatUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

GuiLog.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GuiLog.jfields(this)
    invisible(this)
}
GuiLog.jnew_0 <- function() { this <- JR.newObject(GuiLog.jclass); GuiLog.jinit_0(this); this }

GuiLog.jm_getInstance_0 <- function() {
        return(GuiLog.jstatic_instance())
}

GuiLog.jvm_showDialog_1 <- function(this, msg) {
        error <- JDialog.jnew_0()
        size <- JR.imul(JR.length(msg), 9)
        x <- size
        if (x > 550) {
            x <- 550
        }
        JR.send(JR.send(error, "jm_getContentPane_0"), "jm_setLayout_1", GridLayout.jnew_2(1, 1))
        if (size > 255) {
            y <- 550
            JR.send(error, "jm_setSize_2", x, y)
            JR.send(JR.send(error, "jm_getContentPane_0"), "jm_add_1", JScrollPane.jnew_1(JTextArea.jnew_1(msg)))
        } else if (size > 0) {
            y <- 50
            JR.send(error, "jm_setSize_2", x, y)
            JR.send(JR.send(error, "jm_getContentPane_0"), "jm_add_1", JScrollPane.jnew_1(JLabel.jnew_1(msg)))
        }
        JR.send(error, "jm_show_0")
}
JR.defineMethod(GuiLog.jclass, "jm_showDialog_1", GuiLog.jvm_showDialog_1)

GuiLog.jvm_put_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(GuiLog.jclass, "jm_put_3", GuiLog.jvm_put_3)

GuiLog.jvm_put_4 <- function(this, jp1, jp2, jp3, jp4) {
}
JR.defineMethod(GuiLog.jclass, "jm_put_4", GuiLog.jvm_put_4)



