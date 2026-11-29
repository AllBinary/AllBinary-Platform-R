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

GenericProfileActionsJPanel.jclass <- JR.newClass("GenericProfileActionsJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, genericProfileActions = NULL, genericProfileActionJPanel = NULL, blankGenericProfileActionJPanel = NULL, deleteActionJButton = NULL, genericProfileActionsJList = NULL, genericProfileActionsJPanel = NULL, genericProfileActionsJScrollPane = NULL, newActionJButton = NULL, newProfileActionJDialog = NULL, newProfileActionJLabel = NULL, newProfileActionJTextField = NULL, okNewProfileActionJButton = NULL, saveJButton = NULL), FALSE)
GenericProfileActionsJPanel.jclinitDone <- FALSE
GenericProfileActionsJPanel.jclinit <- function() {
    if (!GenericProfileActionsJPanel.jclinitDone) {
        GenericProfileActionsJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericProfileActionsJPanel.jfields <- function(this) {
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
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GenericProfileActionsJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    GenericProfileActionsJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
GenericProfileActionsJPanel.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionsJPanel.jclass); GenericProfileActionsJPanel.jinit_0(this); this }

GenericProfileActionsJPanel.jvm_initComponents_0 <- function(this) {
        this$newProfileActionJDialog <- JDialog.jnew_0()
        this$newProfileActionJLabel <- JLabel.jnew_0()
        this$okNewProfileActionJButton <- JButton.jnew_0()
        this$newProfileActionJTextField <- JTextField.jnew_0()
        this$genericProfileActionsJPanel <- JPanel.jnew_0()
        this$genericProfileActionsJScrollPane <- JScrollPane.jnew_0()
        this$genericProfileActionsJList <- JList.jnew_0()
        this$newActionJButton <- JButton.jnew_0()
        this$deleteActionJButton <- JButton.jnew_0()
        this$saveJButton <- JButton.jnew_0()
        this$blankGenericProfileActionJPanel <- JPanel.jnew_0()
        JR.send(this$newProfileActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(250, 150))
        JR.send(this$newProfileActionJDialog, "jm_setResizable_1", FALSE)
        JR.send(this$newProfileActionJLabel, "jm_setText_1", "New Action Name")
        JR.send(this$okNewProfileActionJButton, "jm_setText_1", "Ok")
        JR.send(this$okNewProfileActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionsJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okNewProfileActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        newProfileActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$newProfileActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$newProfileActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", newProfileActionJDialogLayout)
        JR.send(newProfileActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(newProfileActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(newProfileActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 93, 93, 93), "jm_addComponent_1", this$okNewProfileActionJButton)), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 75, 75, 75), "jm_addComponent_1", this$newProfileActionJLabel)), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 29, 29, 29), "jm_addComponent_4", this$newProfileActionJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 178, GroupLayout.jstatic_PREFERRED_SIZE()))), "jm_addContainerGap_2", 34, Short.jstatic_MAX_VALUE())))
        JR.send(newProfileActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(newProfileActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(newProfileActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$newProfileActionJLabel), "jm_addGap_3", 21, 21, 21), "jm_addComponent_4", this$newProfileActionJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 20, Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$okNewProfileActionJButton), "jm_addContainerGap_0")))
        JR.send(this$genericProfileActionsJPanel, "jm_setPreferredSize_1", Dimension.jnew_2(10000, 10000))
        JR.send(this$genericProfileActionsJList, "jm_addListSelectionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionsJPanel$Anonymous", function() ListSelectionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_valueChanged_1", function(this, evt) {
                JR.send(this, "jm_genericProfileActionsJListValueChanged_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ListSelectionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$genericProfileActionsJScrollPane, "jm_setViewportView_1", this$genericProfileActionsJList)
        JR.send(this$newActionJButton, "jm_setText_1", "New")
        JR.send(this$newActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionsJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_newActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$deleteActionJButton, "jm_setText_1", "Delete")
        JR.send(this$deleteActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionsJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_deleteActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$saveJButton, "jm_setText_1", "Save")
        JR.send(this$saveJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericProfileActionsJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_saveJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$blankGenericProfileActionJPanel, "jm_setMinimumSize_1", Dimension.jnew_2(500, 300))
        blankGenericProfileActionJPanelLayout <- GroupLayout.jnew_1(this$blankGenericProfileActionJPanel)
        JR.send(this$blankGenericProfileActionJPanel, "jm_setLayout_1", blankGenericProfileActionJPanelLayout)
        JR.send(blankGenericProfileActionJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(blankGenericProfileActionJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 500, Short.jstatic_MAX_VALUE()))
        JR.send(blankGenericProfileActionJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(blankGenericProfileActionJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 296, Short.jstatic_MAX_VALUE()))
        genericProfileActionsJPanelLayout <- GroupLayout.jnew_1(this$genericProfileActionsJPanel)
        JR.send(this$genericProfileActionsJPanel, "jm_setLayout_1", genericProfileActionsJPanelLayout)
        JR.send(genericProfileActionsJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(genericProfileActionsJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(genericProfileActionsJPanelLayout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$genericProfileActionsJScrollPane, GroupLayout.jstatic_PREFERRED_SIZE(), 95, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$blankGenericProfileActionJPanel, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(genericProfileActionsJPanelLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$newActionJButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$deleteActionJButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$saveJButton), "jm_addContainerGap_0")))
        JR.send(genericProfileActionsJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(genericProfileActionsJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(genericProfileActionsJPanelLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(genericProfileActionsJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$newActionJButton), "jm_addComponent_1", this$deleteActionJButton), "jm_addComponent_1", this$saveJButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(genericProfileActionsJPanelLayout, "jm_createParallelGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), FALSE), "jm_addComponent_4", this$blankGenericProfileActionJPanel, 0, 296, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$genericProfileActionsJScrollPane, GroupLayout.jstatic_DEFAULT_SIZE(), 296, Short.jstatic_MAX_VALUE())), "jm_addContainerGap_2", GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$genericProfileActionsJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), 596, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addContainerGap_2", GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$genericProfileActionsJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), 336, GroupLayout.jstatic_PREFERRED_SIZE()))
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_initComponents_0", GenericProfileActionsJPanel.jvm_initComponents_0)

GenericProfileActionsJPanel.jvm_setModel_0 <- function(this) {
        defaultListModelHelper <- JR.send(JR.send(this, "jm_getGenericProfileActions_0"), "jm_getDefaultListModelHelper_0")
        if (JR.send(JR.send(defaultListModelHelper, "jm_getListModel_0"), "jm_getSize_0") > 0) {
            JR.send(this$genericProfileActionsJList, "jm_setModel_1", JR.send(defaultListModelHelper, "jm_getListModel_0"))
        }
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_setModel_0", GenericProfileActionsJPanel.jvm_setModel_0)

GenericProfileActionsJPanel.jvm_saveJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(this, "jm_getGenericProfileActions_0"), "jm_save_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "saveJButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_saveJButtonActionPerformed_1", GenericProfileActionsJPanel.jvm_saveJButtonActionPerformed_1)

GenericProfileActionsJPanel.jvm_updateProfileActionUI_1 <- function(this, profileActionNameString) {
        JR.send(this$blankGenericProfileActionJPanel, "jm_removeAll_0")
        if (!is.null(profileActionNameString)) {
            genericProfileAction <- JR.send(JR.send(this, "jm_getGenericProfileActions_0"), "jm_getAction_1", profileActionNameString)
            JR.send(this, "jm_setGenericProfileActionJPanel_1", GenericProfileActionJPanel.jnew_0())
            JR.send(JR.send(this, "jm_getGenericProfileActionJPanel_0"), "jm_setGenericProfileAction_1", genericProfileAction)
            JR.send(JR.send(this, "jm_getGenericProfileActionJPanel_0"), "jm_updateProfileActionUI_0")
            layout <- JR.send(this$blankGenericProfileActionJPanel, "jm_getLayout_0")
            JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 395, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", JR.send(this, "jm_getGenericProfileActionJPanel_0"), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
            JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 256, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", JR.send(this, "jm_getGenericProfileActionJPanel_0"), GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
            JR.send(this$logUtil, "jm_putF_3", "Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged")
        }
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_updateProfileActionUI_1", GenericProfileActionsJPanel.jvm_updateProfileActionUI_1)

GenericProfileActionsJPanel.jvm_genericProfileActionsJListValueChanged_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            profileActionNameString <- JR.send(this$genericProfileActionsJList, "jm_getSelectedValue_0")
            JR.send(this, "jm_updateProfileActionUI_1", profileActionNameString)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "genericProfileActionsJListValueChanged", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_genericProfileActionsJListValueChanged_1", GenericProfileActionsJPanel.jvm_genericProfileActionsJListValueChanged_1)

GenericProfileActionsJPanel.jvm_okNewProfileActionJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            newActionName <- JR.send(this$newProfileActionJTextField, "jm_getText_0")
            JR.send(JR.send(this, "jm_getGenericProfileActions_0"), "jm_add_1", newActionName)
            JR.send(this, "jm_setModel_0")
            JR.send(this$genericProfileActionsJList, "jm_setSelectedValue_2", newActionName, TRUE)
            JR.send(this$newProfileActionJDialog, "jm_setVisible_1", FALSE)
            JR.send(this, "jm_updateProfileActionUI_1", newActionName)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "okNewProfileActionJButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_okNewProfileActionJButtonActionPerformed_1", GenericProfileActionsJPanel.jvm_okNewProfileActionJButtonActionPerformed_1)

GenericProfileActionsJPanel.jvm_deleteActionJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(this$genericProfileActionsJList, "jm_getSelectedValues_0")
            {
                index <- 0
                while (index < JR.alength(anyType)) {
                nextSelectedValueString <- JR.aget(anyType, index)
                JR.send(JR.send(this, "jm_getGenericProfileActions_0"), "jm_remove_1", nextSelectedValueString)
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_selectFirstElement_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "deleteActionJButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_deleteActionJButtonActionPerformed_1", GenericProfileActionsJPanel.jvm_deleteActionJButtonActionPerformed_1)

GenericProfileActionsJPanel.jvm_selectFirstElement_0 <- function(this) {
        JR.send(this, "jm_setModel_0")
        if (JR.send(JR.send(this$genericProfileActionsJList, "jm_getModel_0"), "jm_getSize_0") > 0) {
            JR.send(this$genericProfileActionsJList, "jm_setSelectedValue_2", JR.send(JR.send(this$genericProfileActionsJList, "jm_getModel_0"), "jm_getElementAt_1", 0), TRUE)
            JR.send(this, "jm_updateProfileActionUI_1", JR.send(JR.send(this$genericProfileActionsJList, "jm_getModel_0"), "jm_getElementAt_1", 0))
        } else {
            JR.send(this$blankGenericProfileActionJPanel, "jm_removeAll_0")
            JR.send(this$blankGenericProfileActionJPanel, "jm_repaint_0")
        }
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_selectFirstElement_0", GenericProfileActionsJPanel.jvm_selectFirstElement_0)

GenericProfileActionsJPanel.jvm_getGenericProfileActionJPanel_0 <- function(this) {
        return(this$genericProfileActionJPanel)
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_getGenericProfileActionJPanel_0", GenericProfileActionsJPanel.jvm_getGenericProfileActionJPanel_0)

GenericProfileActionsJPanel.jvm_setGenericProfileActionJPanel_1 <- function(this, genericProfileActionJPanel) {
        this$genericProfileActionJPanel <- genericProfileActionJPanel
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_setGenericProfileActionJPanel_1", GenericProfileActionsJPanel.jvm_setGenericProfileActionJPanel_1)

GenericProfileActionsJPanel.jvm_getGenericProfileActions_0 <- function(this) {
        return(this$genericProfileActions)
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_getGenericProfileActions_0", GenericProfileActionsJPanel.jvm_getGenericProfileActions_0)

GenericProfileActionsJPanel.jvm_setGenericProfileActions_1 <- function(this, genericProfileActions) {
        this$genericProfileActions <- genericProfileActions
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_setGenericProfileActions_1", GenericProfileActionsJPanel.jvm_setGenericProfileActions_1)

GenericProfileActionsJPanel.jvm_newActionJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this$newProfileActionJDialog, "jm_setVisible_1", TRUE)
}
JR.defineMethod(GenericProfileActionsJPanel.jclass, "jm_newActionJButtonActionPerformed_1", GenericProfileActionsJPanel.jvm_newActionJButtonActionPerformed_1)



