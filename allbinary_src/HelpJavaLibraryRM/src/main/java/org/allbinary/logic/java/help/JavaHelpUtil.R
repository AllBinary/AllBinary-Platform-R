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
# package org.allbinary.logic.java.help

JavaHelpUtil.jclass <- JR.newClass("JavaHelpUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, point = NULL, dimension = NULL, contextSensitiveHelpActionEvent = NULL, commonStrings = NULL), FALSE)
JavaHelpUtil.jcell_instance <- NULL
JavaHelpUtil.jclinitDone <- FALSE
JavaHelpUtil.jclinit <- function() {
    if (!JavaHelpUtil.jclinitDone) {
        JavaHelpUtil.jclinitDone <<- TRUE
        JavaHelpUtil.jcell_instance <<- JavaHelpUtil.jnew_0()
    }
    invisible(NULL)
}
JavaHelpUtil.jstatic_instance <- function() { JavaHelpUtil.jclinit(); JavaHelpUtil.jcell_instance }
JavaHelpUtil.jsetstatic_instance <- function(jvalue) { JavaHelpUtil.jclinit(); JavaHelpUtil.jcell_instance <<- jvalue; invisible(jvalue) }

JavaHelpUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$point <- Point.jnew_2(0, 0)
    this$dimension <- Dimension.jnew_2(640, 480)
    this$contextSensitiveHelpActionEvent <- ActionEvent.jnew_3(JLabel.jnew_0(), ActionEvent.jstatic_ACTION_FIRST(), NULL)
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

JavaHelpUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    JavaHelpUtil.jfields(this)
    invisible(this)
}
JavaHelpUtil.jnew_0 <- function() { this <- JR.newObject(JavaHelpUtil.jclass); JavaHelpUtil.jinit_0(this); this }

JavaHelpUtil.jm_getInstance_0 <- function() {
        return(JavaHelpUtil.jstatic_instance())
}

JavaHelpUtil.jvm_getHelpSet_1 <- function(this, jp1) {
}
JR.defineMethod(JavaHelpUtil.jclass, "jm_getHelpSet_1", JavaHelpUtil.jvm_getHelpSet_1)

JavaHelpUtil.jvm_show_1 <- function(this, helpSet) {
        jcaught1 <- tryCatch({
            helpBroker <- JR.send(helpSet, "jm_createHelpBroker_0")
            JR.send(helpBroker, "jm_setLocation_1", this$point)
            JR.send(helpBroker, "jm_setSize_1", this$dimension)
            JR.send(CSH_DisplayHelpFromSource.jnew_1(helpBroker), "jm_actionPerformed_1", this$contextSensitiveHelpActionEvent)
            JR.send(this$logUtil, "jm_putF_3", "CSH Action", JavaHelpUtil.jm_getInstance_0(), "show")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), JavaHelpUtil.jm_getInstance_0(), "show", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(JavaHelpUtil.jclass, "jm_show_1", JavaHelpUtil.jvm_show_1)

JavaHelpUtil.jm_main_1 <- function(args) {
        jcaught1 <- tryCatch({
            javaHelpUtil <- JavaHelpUtil.jm_getInstance_0()
            JR.send(javaHelpUtil, "jm_show_1", JR.send(javaHelpUtil, "jm_getHelpSet_1", "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            invisible(NULL)
            } else JR.throw(jcaught1)
        }
}



