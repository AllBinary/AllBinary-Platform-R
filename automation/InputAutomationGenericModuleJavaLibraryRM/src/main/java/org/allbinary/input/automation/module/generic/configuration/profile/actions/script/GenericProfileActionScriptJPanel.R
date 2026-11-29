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

GenericProfileActionScriptJPanel.jclass <- JR.newClass("GenericProfileActionScriptJPanel", function() JPanel.jclass, function() list(JTreeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, defaultMutableTreeNode = NULL, genericProfileActionScript = NULL, actionScriptJTree = NULL, jScrollPane1 = NULL), FALSE)
GenericProfileActionScriptJPanel.jclinitDone <- FALSE
GenericProfileActionScriptJPanel.jclinit <- function() {
    if (!GenericProfileActionScriptJPanel.jclinitDone) {
        GenericProfileActionScriptJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericProfileActionScriptJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$defaultMutableTreeNode <- DefaultMutableTreeNode.jnew_1("Root")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericProfileActionScriptJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    GenericProfileActionScriptJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
GenericProfileActionScriptJPanel.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionScriptJPanel.jclass); GenericProfileActionScriptJPanel.jinit_0(this); this }

GenericProfileActionScriptJPanel.jvm_updateJTree_0 <- function(this) {
        defaultTreeModel <- DefaultTreeModel.jnew_1(JR.send(this, "jm_getGenericProfileActionScript_0"))
        JR.send(JR.send(this, "jm_getActionScriptJTree_0"), "jm_setModel_1", defaultTreeModel)
        JR.send(this, "jm_repaint_0")
        JR.send(this$logUtil, "jm_putF_3", "Updated UI", this, "updateJTree")
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_updateJTree_0", GenericProfileActionScriptJPanel.jvm_updateJTree_0)

GenericProfileActionScriptJPanel.jvm_getGenericProfileActionScript_0 <- function(this) {
        return(this$genericProfileActionScript)
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_getGenericProfileActionScript_0", GenericProfileActionScriptJPanel.jvm_getGenericProfileActionScript_0)

GenericProfileActionScriptJPanel.jvm_setGenericProfileActionScript_1 <- function(this, genericProfileActionScript) {
        this$genericProfileActionScript <- genericProfileActionScript
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_setGenericProfileActionScript_1", GenericProfileActionScriptJPanel.jvm_setGenericProfileActionScript_1)

GenericProfileActionScriptJPanel.jvm_getActionScriptJTree_0 <- function(this) {
        return(this$actionScriptJTree)
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_getActionScriptJTree_0", GenericProfileActionScriptJPanel.jvm_getActionScriptJTree_0)

GenericProfileActionScriptJPanel.jvm_setActionScriptJTree_1 <- function(this, actionScriptJTree) {
        this$actionScriptJTree <- actionScriptJTree
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_setActionScriptJTree_1", GenericProfileActionScriptJPanel.jvm_setActionScriptJTree_1)

GenericProfileActionScriptJPanel.jvm_initComponents_0 <- function(this) {
        this$jScrollPane1 <- JScrollPane.jnew_0()
        this$actionScriptJTree <- JTree.jnew_0()
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(this$actionScriptJTree, "jm_setPreferredSize_1", Dimension.jnew_2(500, 500))
        JR.send(this$actionScriptJTree, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionScriptJPanel$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mouseClicked_1", function(this, evt) {
                JR.send(this, "jm_actionScriptJTreeMouseClicked_1", evt)
})
            JR.defineMethod(jaclass, "jm_mouseReleased_1", function(this, evt) {
                JR.send(this, "jm_actionScriptJTreeMouseReleased_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$jScrollPane1, "jm_setViewportView_1", this$actionScriptJTree)
        JR.send(this, "jm_add_1", this$jScrollPane1)
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_initComponents_0", GenericProfileActionScriptJPanel.jvm_initComponents_0)

GenericProfileActionScriptJPanel.jvm_actionScriptJTreeMouseReleased_1 <- function(this, evt) {
        button <- JR.send(evt, "jm_getButton_0")
        if (JR.same(button, MouseEvent.jstatic_BUTTON3())) {
            treePath <- JR.send(JR.send(this, "jm_getActionScriptJTree_0"), "jm_getSelectionPath_0")
            if (!is.null(treePath)) {
                anyType <- JR.send(treePath, "jm_getLastPathComponent_0")
                if (JR.instanceOf(anyType, CustomTreeNodeInterface.jclass)) {
                    customTreeNodeInterface <- anyType
                    jPopupMenu <- JR.send(customTreeNodeInterface, "jm_getJPopupMenu_0")
                    JR.send(jPopupMenu, "jm_show_3", JR.send(evt, "jm_getSource_0"), JR.send(evt, "jm_getX_0"), JR.send(evt, "jm_getY_0"))
                }
            }
        }
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_actionScriptJTreeMouseReleased_1", GenericProfileActionScriptJPanel.jvm_actionScriptJTreeMouseReleased_1)

GenericProfileActionScriptJPanel.jvm_actionScriptJTreeMouseClicked_1 <- function(this, evt) {
}
JR.defineMethod(GenericProfileActionScriptJPanel.jclass, "jm_actionScriptJTreeMouseClicked_1", GenericProfileActionScriptJPanel.jvm_actionScriptJTreeMouseClicked_1)



