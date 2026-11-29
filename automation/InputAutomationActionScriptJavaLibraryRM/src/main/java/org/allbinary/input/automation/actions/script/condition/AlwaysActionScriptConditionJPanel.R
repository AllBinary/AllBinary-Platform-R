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

AlwaysActionScriptConditionJPanel.jclass <- JR.newClass("AlwaysActionScriptConditionJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, alwaysActionScriptConditionInterface = NULL, alwaysActionJButton = NULL, alwaysActionJDialog = NULL, alwaysJComboBox = NULL, jLabel1 = NULL, jLabel2 = NULL, okJButton = NULL, titleJLabel = NULL), FALSE)
AlwaysActionScriptConditionJPanel.jclinitDone <- FALSE
AlwaysActionScriptConditionJPanel.jclinit <- function() {
    if (!AlwaysActionScriptConditionJPanel.jclinitDone) {
        AlwaysActionScriptConditionJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AlwaysActionScriptConditionJPanel.jfields <- function(this) {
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

AlwaysActionScriptConditionJPanel.jinit_1 <- function(this, alwaysActionScriptConditionInterface) {
    JPanel.jinit_0(this)
    AlwaysActionScriptConditionJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
        this$alwaysActionScriptConditionInterface <- alwaysActionScriptConditionInterface
        JR.send(this, "jm_set_0")
    invisible(this)
}
AlwaysActionScriptConditionJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(AlwaysActionScriptConditionJPanel.jclass); AlwaysActionScriptConditionJPanel.jinit_1(this, jp1); this }

AlwaysActionScriptConditionJPanel.jvm_set_0 <- function(this) {
        if (JR.send(this$alwaysActionScriptConditionInterface, "jm_isIsOn_0")) {
            JR.send(this$alwaysJComboBox, "jm_setSelectedIndex_1", 0)
        } else {
            JR.send(this$alwaysJComboBox, "jm_setSelectedIndex_1", 1)
        }
        JR.send(this$alwaysActionScriptConditionInterface, "jm_log_0")
}
JR.defineMethod(AlwaysActionScriptConditionJPanel.jclass, "jm_set_0", AlwaysActionScriptConditionJPanel.jvm_set_0)

AlwaysActionScriptConditionJPanel.jvm_update_0 <- function(this) {
        if (JR.same(JR.send(this$alwaysJComboBox, "jm_getSelectedIndex_0"), 0)) {
            JR.send(this$alwaysActionScriptConditionInterface, "jm_setIsOn_1", TRUE)
        } else {
            JR.send(this$alwaysActionScriptConditionInterface, "jm_setIsOn_1", FALSE)
        }
        JR.send(this$alwaysActionScriptConditionInterface, "jm_log_0")
}
JR.defineMethod(AlwaysActionScriptConditionJPanel.jclass, "jm_update_0", AlwaysActionScriptConditionJPanel.jvm_update_0)

AlwaysActionScriptConditionJPanel.jvm_getAlwaysActionJDialog_0 <- function(this) {
        return(this$alwaysActionJDialog)
}
JR.defineMethod(AlwaysActionScriptConditionJPanel.jclass, "jm_getAlwaysActionJDialog_0", AlwaysActionScriptConditionJPanel.jvm_getAlwaysActionJDialog_0)

AlwaysActionScriptConditionJPanel.jvm_setAlwaysActionJDialog_1 <- function(this, alwaysActionJDialog) {
        this$alwaysActionJDialog <- alwaysActionJDialog
}
JR.defineMethod(AlwaysActionScriptConditionJPanel.jclass, "jm_setAlwaysActionJDialog_1", AlwaysActionScriptConditionJPanel.jvm_setAlwaysActionJDialog_1)

AlwaysActionScriptConditionJPanel.jvm_initComponents_0 <- function(this) {
        this$alwaysActionJDialog <- JDialog.jnew_0()
        this$titleJLabel <- JLabel.jnew_0()
        this$okJButton <- JButton.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$alwaysJComboBox <- JComboBox.jnew_0()
        this$alwaysActionJButton <- JButton.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$alwaysActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(250, 150))
        JR.send(this$titleJLabel, "jm_setText_1", "Always Condition Options")
        JR.send(this$okJButton, "jm_setText_1", "OK")
        JR.send(this$okJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("AlwaysActionScriptConditionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel2, "jm_setText_1", "On:")
        JR.send(this$alwaysJComboBox, "jm_setModel_1", DefaultComboBoxModel.jnew_1(JR.arrayOf(list(), "true", "false")))
        alwaysActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$alwaysActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$alwaysActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", alwaysActionJDialogLayout)
        JR.send(alwaysActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(alwaysActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 47, 47, 47), "jm_addGroup_1", JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createParallelGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), FALSE), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel2), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$alwaysJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addComponent_1", this$titleJLabel))), "jm_addGroup_1", JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 79, 79, 79), "jm_addComponent_1", this$okJButton))), "jm_addContainerGap_2", 45, Short.jstatic_MAX_VALUE())))
        JR.send(alwaysActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(alwaysActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$titleJLabel), "jm_addGap_3", 20, 20, 20), "jm_addGroup_1", JR.send(JR.send(JR.send(alwaysActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_4", this$alwaysJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel2)), "jm_addGap_3", 15, 15, 15), "jm_addComponent_1", this$okJButton), "jm_addContainerGap_0")))
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(100, 0))
        JR.send(this$alwaysActionJButton, "jm_setText_1", "Edit")
        JR.send(this$alwaysActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("AlwaysActionScriptConditionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_alwaysActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Always:")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 33, Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$alwaysActionJButton)))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$alwaysActionJButton)))
}
JR.defineMethod(AlwaysActionScriptConditionJPanel.jclass, "jm_initComponents_0", AlwaysActionScriptConditionJPanel.jvm_initComponents_0)

AlwaysActionScriptConditionJPanel.jvm_okJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_update_0")
        JR.send(JR.send(this, "jm_getAlwaysActionJDialog_0"), "jm_setVisible_1", FALSE)
}
JR.defineMethod(AlwaysActionScriptConditionJPanel.jclass, "jm_okJButtonActionPerformed_1", AlwaysActionScriptConditionJPanel.jvm_okJButtonActionPerformed_1)

AlwaysActionScriptConditionJPanel.jvm_alwaysActionJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getAlwaysActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(AlwaysActionScriptConditionJPanel.jclass, "jm_alwaysActionJButtonActionPerformed_1", AlwaysActionScriptConditionJPanel.jvm_alwaysActionJButtonActionPerformed_1)



