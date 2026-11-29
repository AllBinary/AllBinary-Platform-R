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

MouseActionScriptInputJPanel.jclass <- JR.newClass("MouseActionScriptInputJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, mouseActionScriptInputInterface = NULL, button1JCheckBox = NULL, button2JCheckBox = NULL, inputAutomationTypeJComboBox = NULL, inputTypeJLabel = NULL, jLabel1 = NULL, jLabel2 = NULL, jLabel3 = NULL, jLabel4 = NULL, jLabel5 = NULL, jLabel6 = NULL, mouseActionJButton = NULL, mouseActionJDialog = NULL, mouseDelayJTextField = NULL, mouseXJTextField = NULL, mouseYJTextField = NULL, okJButton = NULL, titleJLabel = NULL), FALSE)
MouseActionScriptInputJPanel.jclinitDone <- FALSE
MouseActionScriptInputJPanel.jclinit <- function() {
    if (!MouseActionScriptInputJPanel.jclinitDone) {
        MouseActionScriptInputJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MouseActionScriptInputJPanel.jfields <- function(this) {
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
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MouseActionScriptInputJPanel.jinit_1 <- function(this, mouseActionScriptInputInterface) {
    JPanel.jinit_0(this)
    MouseActionScriptInputJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(mouseActionScriptInputInterface)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
        this$mouseActionScriptInputInterface <- mouseActionScriptInputInterface
        defaultComboBoxModel <- DefaultComboBoxModel.jnew_0()
        JR.send(defaultComboBoxModel, "jm_addElement_1", TempInputRobotNames.jstatic_LOW_NAME())
        JR.send(defaultComboBoxModel, "jm_addElement_1", TempInputRobotNames.jstatic_SYS_NAME())
        JR.send(defaultComboBoxModel, "jm_addElement_1", InputRobot.jstatic_NAME())
        JR.send(this$inputAutomationTypeJComboBox, "jm_setModel_1", defaultComboBoxModel)
        JR.send(this, "jm_set_0")
    invisible(this)
}
MouseActionScriptInputJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(MouseActionScriptInputJPanel.jclass); MouseActionScriptInputJPanel.jinit_1(this, jp1); this }

MouseActionScriptInputJPanel.jvm_set_0 <- function(this) {
        inputTypeComboBoxModel <- JR.send(this$inputAutomationTypeJComboBox, "jm_getModel_0")
        JR.send(inputTypeComboBoxModel, "jm_setSelectedItem_1", JR.send(JR.send(this$mouseActionScriptInputInterface, "jm_getInputRobotInterface_0"), "jm_getName_0"))
        if (!JR.same((JR.band(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON1_MASK())), 0)) {
            JR.send(this$button1JCheckBox, "jm_setSelected_1", TRUE)
        } else {
            JR.send(this$button1JCheckBox, "jm_setSelected_1", FALSE)
        }
        if (!JR.same((JR.band(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON2_MASK())), 0)) {
            JR.send(this$button2JCheckBox, "jm_setSelected_1", TRUE)
        } else {
            JR.send(this$button2JCheckBox, "jm_setSelected_1", FALSE)
        }
        JR.send(this$mouseDelayJTextField, "jm_setText_1", JR.str(JR.send(this$mouseActionScriptInputInterface, "jm_getTime_0")))
        JR.send(this$mouseXJTextField, "jm_setText_1", JR.str(JR.get(JR.send(this$mouseActionScriptInputInterface, "jm_getPoint_0"), "x")))
        JR.send(this$mouseYJTextField, "jm_setText_1", JR.str(JR.get(JR.send(this$mouseActionScriptInputInterface, "jm_getPoint_0"), "y")))
        JR.send(this$mouseActionScriptInputInterface, "jm_log_0")
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_set_0", MouseActionScriptInputJPanel.jvm_set_0)

MouseActionScriptInputJPanel.jvm_updateInputType_0 <- function(this) {
        comboBoxModel <- JR.send(this$inputAutomationTypeJComboBox, "jm_getModel_0")
        selectedItem <- JR.send(comboBoxModel, "jm_getSelectedItem_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", selectedItem)) {
            JR.send(this$mouseActionScriptInputInterface, "jm_setInputRobotInterface_1", JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_1", selectedItem))
        }
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_updateInputType_0", MouseActionScriptInputJPanel.jvm_updateInputType_0)

MouseActionScriptInputJPanel.jvm_update_0 <- function(this) {
        JR.send(this, "jm_updateInputType_0")
        JR.send(this$mouseActionScriptInputInterface, "jm_setTime_1", Integer.jm_valueOf_1(JR.send(this$mouseDelayJTextField, "jm_getText_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Button State: ", JR.str(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"))), this, "update")
        if (JR.send(this$button1JCheckBox, "jm_isSelected_0")) {
            if (JR.same((JR.band(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON1_MASK())), 0)) {
                JR.send(this$mouseActionScriptInputInterface, "jm_setButtonClicks_1", JR.bor(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON1_MASK()))
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Button 1 Selected: ", JR.str(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"))), this, "update")
            }
        } else {
            if (!JR.same((JR.band(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON1_MASK())), 0)) {
                JR.send(this$mouseActionScriptInputInterface, "jm_setButtonClicks_1", JR.bxor(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON1_MASK()))
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Button 1 Deselected: ", JR.str(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"))), this, "update")
            }
        }
        if (JR.send(this$button2JCheckBox, "jm_isSelected_0")) {
            if (JR.same((JR.band(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON2_MASK())), 0)) {
                JR.send(this$mouseActionScriptInputInterface, "jm_setButtonClicks_1", JR.bor(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON2_MASK()))
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Button 2 Selected: ", JR.str(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"))), this, "update")
            }
        } else {
            if (!JR.same((JR.band(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON2_MASK())), 0)) {
                JR.send(this$mouseActionScriptInputInterface, "jm_setButtonClicks_1", JR.bxor(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON2_MASK()))
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Button 2 Deselected: ", JR.str(JR.send(this$mouseActionScriptInputInterface, "jm_getButtonClicks_0"))), this, "update")
            }
        }
        mouseXString <- JR.send(this$mouseXJTextField, "jm_getText_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", mouseXString) && JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", mouseXString)) {
            JR.set(JR.send(this$mouseActionScriptInputInterface, "jm_getPoint_0"), "x", Integer.jm_parseInt_1(mouseXString))
        }
        mouseYString <- JR.send(this$mouseYJTextField, "jm_getText_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", mouseYString) && JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", mouseYString)) {
            JR.set(JR.send(this$mouseActionScriptInputInterface, "jm_getPoint_0"), "y", Integer.jm_parseInt_1(mouseYString))
        }
        JR.send(this$mouseActionScriptInputInterface, "jm_log_0")
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_update_0", MouseActionScriptInputJPanel.jvm_update_0)

MouseActionScriptInputJPanel.jvm_getMouseActionJDialog_0 <- function(this) {
        return(this$mouseActionJDialog)
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_getMouseActionJDialog_0", MouseActionScriptInputJPanel.jvm_getMouseActionJDialog_0)

MouseActionScriptInputJPanel.jvm_setMouseActionJDialog_1 <- function(this, mouseActionJDialog) {
        this$mouseActionJDialog <- mouseActionJDialog
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_setMouseActionJDialog_1", MouseActionScriptInputJPanel.jvm_setMouseActionJDialog_1)

MouseActionScriptInputJPanel.jvm_initComponents_0 <- function(this) {
        this$mouseActionJDialog <- JDialog.jnew_0()
        this$titleJLabel <- JLabel.jnew_0()
        this$okJButton <- JButton.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$jLabel3 <- JLabel.jnew_0()
        this$button1JCheckBox <- JCheckBox.jnew_0()
        this$button2JCheckBox <- JCheckBox.jnew_0()
        this$jLabel4 <- JLabel.jnew_0()
        this$mouseXJTextField <- JTextField.jnew_0()
        this$jLabel5 <- JLabel.jnew_0()
        this$mouseYJTextField <- JTextField.jnew_0()
        this$inputTypeJLabel <- JLabel.jnew_0()
        this$inputAutomationTypeJComboBox <- JComboBox.jnew_0()
        this$jLabel6 <- JLabel.jnew_0()
        this$mouseDelayJTextField <- JTextField.jnew_0()
        this$mouseActionJButton <- JButton.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$mouseActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(275, 185))
        JR.send(this$titleJLabel, "jm_setText_1", "Mouse Input Options")
        JR.send(this$okJButton, "jm_setText_1", "OK")
        JR.send(this$okJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MouseActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel2, "jm_setText_1", "Buttons:")
        JR.send(this$jLabel3, "jm_setText_1", "Move To:")
        JR.send(this$button1JCheckBox, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ONE"))
        JR.send(this$button1JCheckBox, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$button1JCheckBox, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$button2JCheckBox, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "TWO"))
        JR.send(this$button2JCheckBox, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$button2JCheckBox, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$button2JCheckBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MouseActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_button2JCheckBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel4, "jm_setText_1", "x:")
        JR.send(this$mouseXJTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$jLabel5, "jm_setText_1", "y:")
        JR.send(this$mouseYJTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$inputTypeJLabel, "jm_setText_1", "Input Type:")
        JR.send(this$jLabel6, "jm_setText_1", "Delay:")
        JR.send(this$mouseDelayJTextField, "jm_setText_1", "100")
        mouseActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$mouseActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$mouseActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", mouseActionJDialogLayout)
        JR.send(mouseActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$inputTypeJLabel), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel2), "jm_addGap_3", 25, 25, 25)), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$jLabel3), "jm_addComponent_1", this$jLabel6)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")))), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_5", this$mouseDelayJTextField, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 154, Short.jstatic_MAX_VALUE()), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$titleJLabel), "jm_addGap_3", 45, 45, 45)), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$inputAutomationTypeJComboBox, 0, 154, Short.jstatic_MAX_VALUE())), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$button1JCheckBox), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$button2JCheckBox)), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$okJButton)), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel4), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 5, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$mouseXJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 59, GroupLayout.jstatic_PREFERRED_SIZE()))), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel5), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$mouseYJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 62, Short.jstatic_MAX_VALUE()))))), "jm_addContainerGap_0")))
        JR.send(mouseActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$titleJLabel), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$inputTypeJLabel), "jm_addComponent_4", this$inputAutomationTypeJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$jLabel2, GroupLayout.jstatic_PREFERRED_SIZE(), 15, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$button1JCheckBox), "jm_addComponent_1", this$button2JCheckBox))), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel6), "jm_addComponent_4", this$mouseDelayJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(mouseActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel3), "jm_addComponent_1", this$jLabel4), "jm_addComponent_1", this$jLabel5), "jm_addComponent_4", this$mouseYJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$mouseXJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$okJButton), "jm_addContainerGap_0")))
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(100, 0))
        JR.send(this$mouseActionJButton, "jm_setText_1", "Edit")
        JR.send(this$mouseActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MouseActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_mouseActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Mouse:")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 36, Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$mouseActionJButton)))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$mouseActionJButton)))
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_initComponents_0", MouseActionScriptInputJPanel.jvm_initComponents_0)

MouseActionScriptInputJPanel.jvm_button2JCheckBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_button2JCheckBoxActionPerformed_1", MouseActionScriptInputJPanel.jvm_button2JCheckBoxActionPerformed_1)

MouseActionScriptInputJPanel.jvm_okJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_update_0")
            JR.send(JR.send(this, "jm_getMouseActionJDialog_0"), "jm_setVisible_1", FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "okButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_okJButtonActionPerformed_1", MouseActionScriptInputJPanel.jvm_okJButtonActionPerformed_1)

MouseActionScriptInputJPanel.jvm_mouseActionJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getMouseActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(MouseActionScriptInputJPanel.jclass, "jm_mouseActionJButtonActionPerformed_1", MouseActionScriptInputJPanel.jvm_mouseActionJButtonActionPerformed_1)



