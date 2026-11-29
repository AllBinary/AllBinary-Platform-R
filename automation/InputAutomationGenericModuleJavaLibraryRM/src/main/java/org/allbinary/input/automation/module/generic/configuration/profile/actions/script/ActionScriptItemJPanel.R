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

ActionScriptItemJPanel.jclass <- JR.newClass("ActionScriptItemJPanel", function() JPanel.jclass, function() list(),
    list(childActionScriptConditionJPanel = NULL, newActionScriptConditionJPanel = NULL, newActionScriptInputJPanel = NULL, removeJPanel = NULL, scriptItemJPanel = NULL), FALSE)
ActionScriptItemJPanel.jclinitDone <- FALSE
ActionScriptItemJPanel.jclinit <- function() {
    if (!ActionScriptItemJPanel.jclinitDone) {
        ActionScriptItemJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ActionScriptItemJPanel.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ActionScriptItemJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    ActionScriptItemJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
ActionScriptItemJPanel.jnew_0 <- function() { this <- JR.newObject(ActionScriptItemJPanel.jclass); ActionScriptItemJPanel.jinit_0(this); this }

ActionScriptItemJPanel.jvm_getNewActionScriptInputJPanel_0 <- function(this) {
        return(this$newActionScriptInputJPanel)
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_getNewActionScriptInputJPanel_0", ActionScriptItemJPanel.jvm_getNewActionScriptInputJPanel_0)

ActionScriptItemJPanel.jvm_setNewActionScriptInputJPanel_1 <- function(this, newActionScriptInputJPanel) {
        this$newActionScriptInputJPanel <- newActionScriptInputJPanel
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_setNewActionScriptInputJPanel_1", ActionScriptItemJPanel.jvm_setNewActionScriptInputJPanel_1)

ActionScriptItemJPanel.jvm_getRemoveJPanel_0 <- function(this) {
        return(this$removeJPanel)
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_getRemoveJPanel_0", ActionScriptItemJPanel.jvm_getRemoveJPanel_0)

ActionScriptItemJPanel.jvm_setRemoveJPanel_1 <- function(this, removeJPanel) {
        this$removeJPanel <- removeJPanel
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_setRemoveJPanel_1", ActionScriptItemJPanel.jvm_setRemoveJPanel_1)

ActionScriptItemJPanel.jvm_getScriptItemJPanel_0 <- function(this) {
        return(this$scriptItemJPanel)
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_getScriptItemJPanel_0", ActionScriptItemJPanel.jvm_getScriptItemJPanel_0)

ActionScriptItemJPanel.jvm_setScriptItemJPanel_1 <- function(this, scriptItemJPanel) {
        this$scriptItemJPanel <- scriptItemJPanel
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_setScriptItemJPanel_1", ActionScriptItemJPanel.jvm_setScriptItemJPanel_1)

ActionScriptItemJPanel.jvm_getNewActionScriptConditionJPanel_0 <- function(this) {
        return(this$newActionScriptConditionJPanel)
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_getNewActionScriptConditionJPanel_0", ActionScriptItemJPanel.jvm_getNewActionScriptConditionJPanel_0)

ActionScriptItemJPanel.jvm_setNewActionScriptConditionJPanel_1 <- function(this, newActionScriptConditionJPanel) {
        this$newActionScriptConditionJPanel <- newActionScriptConditionJPanel
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_setNewActionScriptConditionJPanel_1", ActionScriptItemJPanel.jvm_setNewActionScriptConditionJPanel_1)

ActionScriptItemJPanel.jvm_getChildActionScriptConditionJPanel_0 <- function(this) {
        return(this$childActionScriptConditionJPanel)
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_getChildActionScriptConditionJPanel_0", ActionScriptItemJPanel.jvm_getChildActionScriptConditionJPanel_0)

ActionScriptItemJPanel.jvm_setChildActionScriptConditionJPanel_1 <- function(this, childActionScriptConditionJPanel) {
        this$childActionScriptConditionJPanel <- childActionScriptConditionJPanel
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_setChildActionScriptConditionJPanel_1", ActionScriptItemJPanel.jvm_setChildActionScriptConditionJPanel_1)

ActionScriptItemJPanel.jvm_initComponents_0 <- function(this) {
        this$newActionScriptInputJPanel <- JPanel.jnew_0()
        this$childActionScriptConditionJPanel <- JPanel.jnew_0()
        this$newActionScriptConditionJPanel <- JPanel.jnew_0()
        this$scriptItemJPanel <- JPanel.jnew_0()
        this$removeJPanel <- JPanel.jnew_0()
        JR.send(this$newActionScriptInputJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        childActionScriptConditionJPanelLayout <- GroupLayout.jnew_1(this$childActionScriptConditionJPanel)
        JR.send(this$childActionScriptConditionJPanel, "jm_setLayout_1", childActionScriptConditionJPanelLayout)
        JR.send(childActionScriptConditionJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(childActionScriptConditionJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 229, Short.jstatic_MAX_VALUE()))
        JR.send(childActionScriptConditionJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(childActionScriptConditionJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 8, Short.jstatic_MAX_VALUE()))
        JR.send(this$newActionScriptConditionJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(this$scriptItemJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
        JR.send(this$removeJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
        JR.send(this$removeJPanel, "jm_setMinimumSize_1", Dimension.jnew_2(30, 20))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$scriptItemJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), 167, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$removeJPanel, GroupLayout.jstatic_DEFAULT_SIZE(), 56, Short.jstatic_MAX_VALUE())), "jm_addComponent_4", this$newActionScriptInputJPanel, GroupLayout.jstatic_DEFAULT_SIZE(), 229, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$newActionScriptConditionJPanel, GroupLayout.jstatic_DEFAULT_SIZE(), 229, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$childActionScriptConditionJPanel, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$scriptItemJPanel, GroupLayout.jstatic_DEFAULT_SIZE(), 31, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$removeJPanel, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 31, Short.jstatic_MAX_VALUE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$childActionScriptConditionJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$newActionScriptConditionJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), 28, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$newActionScriptInputJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), 30, GroupLayout.jstatic_PREFERRED_SIZE())))
}
JR.defineMethod(ActionScriptItemJPanel.jclass, "jm_initComponents_0", ActionScriptItemJPanel.jvm_initComponents_0)



