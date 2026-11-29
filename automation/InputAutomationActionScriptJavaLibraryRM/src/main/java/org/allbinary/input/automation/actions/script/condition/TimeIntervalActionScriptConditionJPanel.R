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
# package org.allbinary.input.automation.actions.script.condition

TimeIntervalActionScriptConditionJPanel.jclass <- JR.newClass("TimeIntervalActionScriptConditionJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, timeIntervalActionScriptConditionInterface = NULL, jLabel1 = NULL, jLabel2 = NULL, okJButton = NULL, timeIntervalActionJButton = NULL, timeIntervalActionJDialog = NULL, timeIntervalJTextField = NULL, titleJLabel = NULL), FALSE)
TimeIntervalActionScriptConditionJPanel.jclinitDone <- FALSE
TimeIntervalActionScriptConditionJPanel.jclinit <- function() {
    if (!TimeIntervalActionScriptConditionJPanel.jclinitDone) {
        TimeIntervalActionScriptConditionJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimeIntervalActionScriptConditionJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TimeIntervalActionScriptConditionJPanel.jinit_1 <- function(this, timeIntervalActionScriptConditionInterface) {
    JPanel.jinit_0(this)
    TimeIntervalActionScriptConditionJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
        this$timeIntervalActionScriptConditionInterface <- timeIntervalActionScriptConditionInterface
        JR.send(this, "jm_set_0")
    invisible(this)
}
TimeIntervalActionScriptConditionJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(TimeIntervalActionScriptConditionJPanel.jclass); TimeIntervalActionScriptConditionJPanel.jinit_1(this, jp1); this }

TimeIntervalActionScriptConditionJPanel.jvm_set_0 <- function(this) {
        JR.send(JR.send(this, "jm_getTimeIntervalJTextField_0"), "jm_setText_1", JR.str(JR.get(JR.send(this$timeIntervalActionScriptConditionInterface, "jm_getTimeDelayHelper_0"), "delay")))
        JR.send(this$timeIntervalActionScriptConditionInterface, "jm_log_0")
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_set_0", TimeIntervalActionScriptConditionJPanel.jvm_set_0)

TimeIntervalActionScriptConditionJPanel.jvm_update_0 <- function(this) {
        JR.set(JR.send(this$timeIntervalActionScriptConditionInterface, "jm_getTimeDelayHelper_0"), "delay", Integer.jm_valueOf_1(JR.send(JR.send(this, "jm_getTimeIntervalJTextField_0"), "jm_getText_0")))
        JR.send(this$timeIntervalActionScriptConditionInterface, "jm_log_0")
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_update_0", TimeIntervalActionScriptConditionJPanel.jvm_update_0)

TimeIntervalActionScriptConditionJPanel.jvm_getTimeIntervalJTextField_0 <- function(this) {
        return(this$timeIntervalJTextField)
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_getTimeIntervalJTextField_0", TimeIntervalActionScriptConditionJPanel.jvm_getTimeIntervalJTextField_0)

TimeIntervalActionScriptConditionJPanel.jvm_setTimeIntervalJTextField_1 <- function(this, timeIntervalJTextField) {
        this$timeIntervalJTextField <- timeIntervalJTextField
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_setTimeIntervalJTextField_1", TimeIntervalActionScriptConditionJPanel.jvm_setTimeIntervalJTextField_1)

TimeIntervalActionScriptConditionJPanel.jvm_getTimeIntervalActionJDialog_0 <- function(this) {
        return(this$timeIntervalActionJDialog)
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_getTimeIntervalActionJDialog_0", TimeIntervalActionScriptConditionJPanel.jvm_getTimeIntervalActionJDialog_0)

TimeIntervalActionScriptConditionJPanel.jvm_setTimeIntervalActionJDialog_1 <- function(this, timeIntervalActionJDialog) {
        this$timeIntervalActionJDialog <- timeIntervalActionJDialog
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_setTimeIntervalActionJDialog_1", TimeIntervalActionScriptConditionJPanel.jvm_setTimeIntervalActionJDialog_1)

TimeIntervalActionScriptConditionJPanel.jvm_initComponents_0 <- function(this) {
        this$timeIntervalActionJDialog <- JDialog.jnew_0()
        this$titleJLabel <- JLabel.jnew_0()
        this$okJButton <- JButton.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$timeIntervalJTextField <- JTextField.jnew_0()
        this$timeIntervalActionJButton <- JButton.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$timeIntervalActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(250, 150))
        JR.send(this$titleJLabel, "jm_setText_1", "Time Interval Condition Options")
        JR.send(this$okJButton, "jm_setText_1", "OK")
        JR.send(this$okJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("TimeIntervalActionScriptConditionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel2, "jm_setText_1", "Time (ms):")
        timeIntervalActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$timeIntervalActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$timeIntervalActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", timeIntervalActionJDialogLayout)
        JR.send(timeIntervalActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 82, 82, 82), "jm_addComponent_1", this$okJButton)), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 32, 32, 32), "jm_addGroup_1", JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel2), "jm_addGap_3", 16, 16, 16), "jm_addComponent_4", this$timeIntervalJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 85, Short.jstatic_MAX_VALUE())), "jm_addComponent_1", this$titleJLabel)))), "jm_addContainerGap_2", 36, Short.jstatic_MAX_VALUE())))
        JR.send(timeIntervalActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$titleJLabel), "jm_addGap_3", 20, 20, 20), "jm_addGroup_1", JR.send(JR.send(JR.send(timeIntervalActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel2), "jm_addComponent_4", this$timeIntervalJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGap_3", 15, 15, 15), "jm_addComponent_1", this$okJButton), "jm_addContainerGap_0")))
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(100, 0))
        JR.send(this$timeIntervalActionJButton, "jm_setText_1", "Edit")
        JR.send(this$timeIntervalActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("TimeIntervalActionScriptConditionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_timeIntervalActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Time Interval:")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$timeIntervalActionJButton)))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$timeIntervalActionJButton)))
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_initComponents_0", TimeIntervalActionScriptConditionJPanel.jvm_initComponents_0)

TimeIntervalActionScriptConditionJPanel.jvm_okJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_update_0")
        JR.send(JR.send(this, "jm_getTimeIntervalActionJDialog_0"), "jm_setVisible_1", FALSE)
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_okJButtonActionPerformed_1", TimeIntervalActionScriptConditionJPanel.jvm_okJButtonActionPerformed_1)

TimeIntervalActionScriptConditionJPanel.jvm_timeIntervalActionJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getTimeIntervalActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(TimeIntervalActionScriptConditionJPanel.jclass, "jm_timeIntervalActionJButtonActionPerformed_1", TimeIntervalActionScriptConditionJPanel.jvm_timeIntervalActionJButtonActionPerformed_1)



