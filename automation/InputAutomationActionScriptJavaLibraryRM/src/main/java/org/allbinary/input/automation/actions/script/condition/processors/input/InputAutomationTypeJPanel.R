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
# package org.allbinary.input.automation.actions.script.condition.processors.input

InputAutomationTypeJPanel.jclass <- JR.newClass("InputAutomationTypeJPanel", function() JPanel.jclass, function() list(),
    list(inputAutomationTypeJComboBox = NULL, jLabel1 = NULL), FALSE)
InputAutomationTypeJPanel.jclinitDone <- FALSE
InputAutomationTypeJPanel.jclinit <- function() {
    if (!InputAutomationTypeJPanel.jclinitDone) {
        InputAutomationTypeJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputAutomationTypeJPanel.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputAutomationTypeJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    InputAutomationTypeJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
InputAutomationTypeJPanel.jnew_0 <- function() { this <- JR.newObject(InputAutomationTypeJPanel.jclass); InputAutomationTypeJPanel.jinit_0(this); this }

InputAutomationTypeJPanel.jvm_getInputAutomationTypeJComboBox_0 <- function(this) {
        return(this$inputAutomationTypeJComboBox)
}
JR.defineMethod(InputAutomationTypeJPanel.jclass, "jm_getInputAutomationTypeJComboBox_0", InputAutomationTypeJPanel.jvm_getInputAutomationTypeJComboBox_0)

InputAutomationTypeJPanel.jvm_setInputAutomationTypeJComboBox_1 <- function(this, inputAutomationTypeJComboBox) {
        this$inputAutomationTypeJComboBox <- inputAutomationTypeJComboBox
}
JR.defineMethod(InputAutomationTypeJPanel.jclass, "jm_setInputAutomationTypeJComboBox_1", InputAutomationTypeJPanel.jvm_setInputAutomationTypeJComboBox_1)

InputAutomationTypeJPanel.jvm_initComponents_0 <- function(this) {
        this$inputAutomationTypeJComboBox <- JComboBox.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$inputAutomationTypeJComboBox, "jm_setModel_1", DefaultComboBoxModel.jnew_1(JR.arrayOf(list(), "DirectX", "DirectX 8", "Low Level", "Java Robot")))
        JR.send(this$jLabel1, "jm_setText_1", "Input Type:")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$inputAutomationTypeJComboBox, 0, 98, Short.jstatic_MAX_VALUE())))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_4", this$inputAutomationTypeJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())))
}
JR.defineMethod(InputAutomationTypeJPanel.jclass, "jm_initComponents_0", InputAutomationTypeJPanel.jvm_initComponents_0)



