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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

GenericProfileActionJPanel.jclass <- JR.newClass("GenericProfileActionJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, genericProfileAction = NULL, genericProfileActionScriptJPanel = NULL, blankProfileActionScriptJPanel = NULL, genericProfileActionScriptJScrollPane = NULL, ifJLabel = NULL, newAlwaysJButton = NULL, newColorAtJButton = NULL, newTimeIntervalJButton = NULL), FALSE)
GenericProfileActionJPanel.jclinitDone <- FALSE
GenericProfileActionJPanel.jclinit <- function() {
    if (!GenericProfileActionJPanel.jclinitDone) {
        GenericProfileActionJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericProfileActionJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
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

GenericProfileActionJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    GenericProfileActionJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
GenericProfileActionJPanel.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionJPanel.jclass); GenericProfileActionJPanel.jinit_0(this); this }

GenericProfileActionJPanel.jvm_updateProfileActionUI_0 <- function(this) {
        JR.send(this$blankProfileActionScriptJPanel, "jm_removeAll_0")
        genericProfileActionScriptJPanel <- GenericProfileActionScriptJPanel.jnew_0()
        JR.send(JTreeInterfaceFactory.jm_getInstance_0(), "jm_set_1", genericProfileActionScriptJPanel)
        JR.send(this, "jm_setGenericProfileActionScriptJPanel_1", genericProfileActionScriptJPanel)
        JR.send(JR.send(this, "jm_getGenericProfileActionScriptJPanel_0"), "jm_setGenericProfileActionScript_1", JR.send(JR.send(this, "jm_getGenericProfileAction_0"), "jm_getGenericProfileActionScript_0"))
        JR.send(JR.send(this, "jm_getGenericProfileActionScriptJPanel_0"), "jm_updateJTree_0")
        layout <- JR.send(this$blankProfileActionScriptJPanel, "jm_getLayout_0")
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 395, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", JR.send(this, "jm_getGenericProfileActionScriptJPanel_0"), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 256, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", JR.send(this, "jm_getGenericProfileActionScriptJPanel_0"), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
        JR.send(this$logUtil, "jm_putF_3", "Updated UI", this, "updateUI")
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_updateProfileActionUI_0", GenericProfileActionJPanel.jvm_updateProfileActionUI_0)

GenericProfileActionJPanel.jvm_getGenericProfileAction_0 <- function(this) {
        return(this$genericProfileAction)
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_getGenericProfileAction_0", GenericProfileActionJPanel.jvm_getGenericProfileAction_0)

GenericProfileActionJPanel.jvm_setGenericProfileAction_1 <- function(this, genericProfileAction) {
        this$genericProfileAction <- genericProfileAction
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_setGenericProfileAction_1", GenericProfileActionJPanel.jvm_setGenericProfileAction_1)

GenericProfileActionJPanel.jvm_getGenericProfileActionScriptJPanel_0 <- function(this) {
        return(this$genericProfileActionScriptJPanel)
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_getGenericProfileActionScriptJPanel_0", GenericProfileActionJPanel.jvm_getGenericProfileActionScriptJPanel_0)

GenericProfileActionJPanel.jvm_setGenericProfileActionScriptJPanel_1 <- function(this, genericProfileActionScriptJPanel) {
        this$genericProfileActionScriptJPanel <- genericProfileActionScriptJPanel
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_setGenericProfileActionScriptJPanel_1", GenericProfileActionJPanel.jvm_setGenericProfileActionScriptJPanel_1)

GenericProfileActionJPanel.jvm_initComponents_0 <- function(this) {
        this$genericProfileActionScriptJScrollPane <- JScrollPane.jnew_0()
        this$blankProfileActionScriptJPanel <- JPanel.jnew_0()
        this$ifJLabel <- JLabel.jnew_0()
        this$newColorAtJButton <- JButton.jnew_0()
        this$newTimeIntervalJButton <- JButton.jnew_0()
        this$newAlwaysJButton <- JButton.jnew_0()
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(440, 275))
        JR.send(this, "jm_setPreferredSize_1", Dimension.jnew_2(440, 275))
        JR.send(this$genericProfileActionScriptJScrollPane, "jm_setPreferredSize_1", Dimension.jnew_2(474, 270))
        JR.send(this$blankProfileActionScriptJPanel, "jm_setMinimumSize_1", Dimension.jnew_2(400, 200))
        blankProfileActionScriptJPanelLayout <- GroupLayout.jnew_1(this$blankProfileActionScriptJPanel)
        JR.send(this$blankProfileActionScriptJPanel, "jm_setLayout_1", blankProfileActionScriptJPanelLayout)
        JR.send(blankProfileActionScriptJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(blankProfileActionScriptJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 9996, Short.jstatic_MAX_VALUE()))
        JR.send(blankProfileActionScriptJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(blankProfileActionScriptJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 9967, Short.jstatic_MAX_VALUE()))
        JR.send(this$genericProfileActionScriptJScrollPane, "jm_setViewportView_1", this$blankProfileActionScriptJPanel)
        JR.send(this$ifJLabel, "jm_setText_1", "Conditions:")
        JR.send(this$newColorAtJButton, "jm_setText_1", "Color Range At")
        JR.send(this$newColorAtJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_newColorAtJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$newTimeIntervalJButton, "jm_setText_1", "Time Interval")
        JR.send(this$newTimeIntervalJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_newTimeIntervalJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$newAlwaysJButton, "jm_setText_1", "Always On/Off")
        JR.send(this$newAlwaysJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_newAlwaysJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$ifJLabel), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$newColorAtJButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$newTimeIntervalJButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$newAlwaysJButton), "jm_addContainerGap_2", 61, Short.jstatic_MAX_VALUE())), "jm_addComponent_4", this$genericProfileActionScriptJScrollPane, GroupLayout.jstatic_DEFAULT_SIZE(), 440, Short.jstatic_MAX_VALUE()))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_4", this$ifJLabel, GroupLayout.jstatic_PREFERRED_SIZE(), 14, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$newColorAtJButton), "jm_addComponent_1", this$newTimeIntervalJButton), "jm_addComponent_1", this$newAlwaysJButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$genericProfileActionScriptJScrollPane, GroupLayout.jstatic_DEFAULT_SIZE(), 246, Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_initComponents_0", GenericProfileActionJPanel.jvm_initComponents_0)

GenericProfileActionJPanel.jvm_newTimeIntervalJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this$logUtil, "jm_putF_3", "New Time Interval Action Condition", this, "newTimeIntervalJButtonActionPerformed")
        JR.send(JR.send(JR.send(this, "jm_getGenericProfileAction_0"), "jm_getGenericProfileActionScript_0"), "jm_addCondition_1", TimeIntervalActionScriptCondition.jnew_0())
        JR.send(this, "jm_updateProfileActionUI_0")
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_newTimeIntervalJButtonActionPerformed_1", GenericProfileActionJPanel.jvm_newTimeIntervalJButtonActionPerformed_1)

GenericProfileActionJPanel.jvm_newAlwaysJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this$logUtil, "jm_putF_3", "New EveryTime Action Condition", this, "newEveryTimeJButtonActionPerformed")
        JR.send(JR.send(JR.send(this, "jm_getGenericProfileAction_0"), "jm_getGenericProfileActionScript_0"), "jm_addCondition_1", AlwaysActionScriptCondition.jnew_0())
        JR.send(this, "jm_updateProfileActionUI_0")
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_newAlwaysJButtonActionPerformed_1", GenericProfileActionJPanel.jvm_newAlwaysJButtonActionPerformed_1)

GenericProfileActionJPanel.jvm_newColorAtJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this$logUtil, "jm_putF_3", "New Color At Action Condition", this, "newColorAtJButtonActionPerformed")
        JR.send(JR.send(JR.send(this, "jm_getGenericProfileAction_0"), "jm_getGenericProfileActionScript_0"), "jm_addCondition_1", ColorAtActionScriptCondition.jnew_0())
        JR.send(this, "jm_updateProfileActionUI_0")
}
JR.defineMethod(GenericProfileActionJPanel.jclass, "jm_newColorAtJButtonActionPerformed_1", GenericProfileActionJPanel.jvm_newColorAtJButtonActionPerformed_1)



