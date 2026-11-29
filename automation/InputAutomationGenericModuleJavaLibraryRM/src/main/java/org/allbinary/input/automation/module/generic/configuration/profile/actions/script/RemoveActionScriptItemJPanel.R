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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

RemoveActionScriptItemJPanel.jclass <- JR.newClass("RemoveActionScriptItemJPanel", function() Panel.jclass, function() list(),
    list(logUtil = NULL, genericProfileActionJPanel = NULL, profileActionScriptConditionInterface = NULL, removeJButton = NULL), FALSE)
RemoveActionScriptItemJPanel.jclinitDone <- FALSE
RemoveActionScriptItemJPanel.jclinit <- function() {
    if (!RemoveActionScriptItemJPanel.jclinitDone) {
        RemoveActionScriptItemJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RemoveActionScriptItemJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RemoveActionScriptItemJPanel.jinit_2 <- function(this, genericProfileActionJPanel, profileActionScriptConditionInterface) {
    Panel.jinit_0(this)
    RemoveActionScriptItemJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        this$genericProfileActionJPanel <- genericProfileActionJPanel
        this$profileActionScriptConditionInterface <- profileActionScriptConditionInterface
    invisible(this)
}
RemoveActionScriptItemJPanel.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RemoveActionScriptItemJPanel.jclass); RemoveActionScriptItemJPanel.jinit_2(this, jp1, jp2); this }

RemoveActionScriptItemJPanel.jvm_initComponents_0 <- function(this) {
        this$removeJButton <- JButton.jnew_0()
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_0())
        JR.send(this$removeJButton, "jm_setText_1", "Remove")
        JR.send(this$removeJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("RemoveActionScriptItemJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_removeJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this, "jm_add_1", this$removeJButton)
}
JR.defineMethod(RemoveActionScriptItemJPanel.jclass, "jm_initComponents_0", RemoveActionScriptItemJPanel.jvm_initComponents_0)

RemoveActionScriptItemJPanel.jvm_removeJButtonActionPerformed_1 <- function(this, evt) {
        genericProfileAction <- JR.send(this$genericProfileActionJPanel, "jm_getGenericProfileAction_0")
        if (is.null(genericProfileAction)) {
            JR.send(this$logUtil, "jm_putF_3", "GenericProfileAction was null", this, "removeJButtonActionPerformed")
            return(invisible(NULL))
        }
        JR.send(JR.send(genericProfileAction, "jm_getGenericProfileActionScript_0"), "jm_removeCondition_1", this$profileActionScriptConditionInterface)
        JR.send(this$genericProfileActionJPanel, "jm_updateProfileActionUI_0")
}
JR.defineMethod(RemoveActionScriptItemJPanel.jclass, "jm_removeJButtonActionPerformed_1", RemoveActionScriptItemJPanel.jvm_removeJButtonActionPerformed_1)



