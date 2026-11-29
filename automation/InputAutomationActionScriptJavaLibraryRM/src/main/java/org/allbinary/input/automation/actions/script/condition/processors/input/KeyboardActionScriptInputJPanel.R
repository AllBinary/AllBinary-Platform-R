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

KeyboardActionScriptInputJPanel.jclass <- JR.newClass("KeyboardActionScriptInputJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, keyActionScriptInputInterface = NULL, addKeyJLabel = NULL, delayBetweenJLabel = NULL, delayJTextField = NULL, holdTimeJLabel = NULL, inputAutomationTypeJComboBox = NULL, inputTypeJLabel = NULL, jLabel1 = NULL, jPanel1 = NULL, keyActionJButton = NULL, keyActionJDialog = NULL, keyIntegerJComboBox = NULL, keyNameJComboBox = NULL, normalJRadioButton = NULL, okJButton = NULL, pressJRadioButton = NULL, releaseJRadioButton = NULL, sequenceJRadioButton = NULL, simultaneousJRadioButton = NULL, testJLabel = NULL, textJTextField = NULL, timeJTextField = NULL, titleJLabel = NULL), FALSE)
KeyboardActionScriptInputJPanel.jclinitDone <- FALSE
KeyboardActionScriptInputJPanel.jclinit <- function() {
    if (!KeyboardActionScriptInputJPanel.jclinitDone) {
        KeyboardActionScriptInputJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyboardActionScriptInputJPanel.jfields <- function(this) {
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
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

KeyboardActionScriptInputJPanel.jinit_1 <- function(this, keyActionScriptInputInterface) {
    JPanel.jinit_0(this)
    KeyboardActionScriptInputJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
        this$keyActionScriptInputInterface <- keyActionScriptInputInterface
        defaultComboBoxModel <- DefaultComboBoxModel.jnew_0()
        JR.send(defaultComboBoxModel, "jm_addElement_1", TempInputRobotNames.jstatic_DX_NAME())
        JR.send(defaultComboBoxModel, "jm_addElement_1", InputRobot.jstatic_NAME())
        JR.send(this$inputAutomationTypeJComboBox, "jm_setModel_1", defaultComboBoxModel)
        JR.send(this$keyNameJComboBox, "jm_setModel_1", KeyNameDefaultComboBoxModelFactory.jm_getInstance_0())
        JR.send(this$keyIntegerJComboBox, "jm_setModel_1", KeyCharDefaultComboBoxModelFactory.jm_getInstance_0())
        if (JR.send(this$keyActionScriptInputInterface, "jm_isNormal_0")) {
            JR.send(this$normalJRadioButton, "jm_setSelected_1", TRUE)
            JR.send(this$pressJRadioButton, "jm_setSelected_1", FALSE)
            JR.send(this$releaseJRadioButton, "jm_setSelected_1", FALSE)
        } else if (JR.send(this$keyActionScriptInputInterface, "jm_isPress_0")) {
            JR.send(this$normalJRadioButton, "jm_setSelected_1", FALSE)
            JR.send(this$pressJRadioButton, "jm_setSelected_1", TRUE)
            JR.send(this$releaseJRadioButton, "jm_setSelected_1", FALSE)
        } else if (JR.send(this$keyActionScriptInputInterface, "jm_isRelease_0")) {
            JR.send(this$normalJRadioButton, "jm_setSelected_1", FALSE)
            JR.send(this$pressJRadioButton, "jm_setSelected_1", FALSE)
            JR.send(this$releaseJRadioButton, "jm_setSelected_1", TRUE)
        }
        JR.send(this, "jm_set_0")
    invisible(this)
}
KeyboardActionScriptInputJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(KeyboardActionScriptInputJPanel.jclass); KeyboardActionScriptInputJPanel.jinit_1(this, jp1); this }

KeyboardActionScriptInputJPanel.jvm_set_0 <- function(this) {
        inputTypeComboBoxModel <- JR.send(this$inputAutomationTypeJComboBox, "jm_getModel_0")
        JR.send(inputTypeComboBoxModel, "jm_setSelectedItem_1", JR.send(JR.send(this$keyActionScriptInputInterface, "jm_getInputRobotInterface_0"), "jm_getName_0"))
        JR.send(this$textJTextField, "jm_setText_1", JR.send(this$keyActionScriptInputInterface, "jm_getText_0"))
        JR.send(this$delayJTextField, "jm_setText_1", JR.str(JR.send(this$keyActionScriptInputInterface, "jm_getDelayBetweenKeys_0")))
        JR.send(this$timeJTextField, "jm_setText_1", JR.str(JR.send(this$keyActionScriptInputInterface, "jm_getTime_0")))
        JR.send(this$keyActionScriptInputInterface, "jm_log_0")
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_set_0", KeyboardActionScriptInputJPanel.jvm_set_0)

KeyboardActionScriptInputJPanel.jvm_updateInputType_0 <- function(this) {
        comboBoxModel <- JR.send(this$inputAutomationTypeJComboBox, "jm_getModel_0")
        selectedItem <- JR.send(comboBoxModel, "jm_getSelectedItem_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", selectedItem)) {
            JR.send(this$keyActionScriptInputInterface, "jm_setInputRobotInterface_1", JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_1", selectedItem))
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_updateInputType_0", KeyboardActionScriptInputJPanel.jvm_updateInputType_0)

KeyboardActionScriptInputJPanel.jvm_getSelectedKey_0 <- function(this) {
        comboBoxModel <- JR.send(this$keyNameJComboBox, "jm_getModel_0")
        selectedItem <- JR.send(comboBoxModel, "jm_getSelectedItem_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", selectedItem)) {
            return(JR.send(KeySingletonFactory.jm_getHashtable_0(), "jm_get_1", selectedItem))
        }
        return(NULL)
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_getSelectedKey_0", KeyboardActionScriptInputJPanel.jvm_getSelectedKey_0)

KeyboardActionScriptInputJPanel.jvm_updateKeys_0 <- function(this) {
        text <- JR.send(this$textJTextField, "jm_getText_0")
        JR.send(this$keyActionScriptInputInterface, "jm_setText_1", text)
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_updateKeys_0", KeyboardActionScriptInputJPanel.jvm_updateKeys_0)

KeyboardActionScriptInputJPanel.jvm_update_0 <- function(this) {
        JR.send(this, "jm_updateInputType_0")
        JR.send(this, "jm_updateKeys_0")
        JR.send(this$keyActionScriptInputInterface, "jm_setTime_1", JR.send(Integer.jm_valueOf_1(JR.send(this$timeJTextField, "jm_getText_0")), "jm_intValue_0"))
        JR.send(this$keyActionScriptInputInterface, "jm_log_0")
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_update_0", KeyboardActionScriptInputJPanel.jvm_update_0)

KeyboardActionScriptInputJPanel.jvm_getKeyActionJDialog_0 <- function(this) {
        return(this$keyActionJDialog)
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_getKeyActionJDialog_0", KeyboardActionScriptInputJPanel.jvm_getKeyActionJDialog_0)

KeyboardActionScriptInputJPanel.jvm_setKeyActionJDialog_1 <- function(this, keyActionJDialog) {
        this$keyActionJDialog <- keyActionJDialog
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_setKeyActionJDialog_1", KeyboardActionScriptInputJPanel.jvm_setKeyActionJDialog_1)

KeyboardActionScriptInputJPanel.jvm_initComponents_0 <- function(this) {
        this$keyActionJDialog <- JDialog.jnew_0()
        this$titleJLabel <- JLabel.jnew_0()
        this$addKeyJLabel <- JLabel.jnew_0()
        this$keyNameJComboBox <- JComboBox.jnew_0()
        this$timeJTextField <- JTextField.jnew_0()
        this$holdTimeJLabel <- JLabel.jnew_0()
        this$inputAutomationTypeJComboBox <- JComboBox.jnew_0()
        this$inputTypeJLabel <- JLabel.jnew_0()
        this$delayJTextField <- JTextField.jnew_0()
        this$delayBetweenJLabel <- JLabel.jnew_0()
        this$testJLabel <- JLabel.jnew_0()
        this$textJTextField <- JTextField.jnew_0()
        this$pressJRadioButton <- JRadioButton.jnew_0()
        this$releaseJRadioButton <- JRadioButton.jnew_0()
        this$normalJRadioButton <- JRadioButton.jnew_0()
        this$simultaneousJRadioButton <- JRadioButton.jnew_0()
        this$sequenceJRadioButton <- JRadioButton.jnew_0()
        this$jPanel1 <- JPanel.jnew_0()
        this$okJButton <- JButton.jnew_0()
        this$keyIntegerJComboBox <- JComboBox.jnew_0()
        this$keyActionJButton <- JButton.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$keyActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(255, 280))
        JR.send(this$titleJLabel, "jm_setHorizontalAlignment_1", SwingConstants.jstatic_CENTER())
        JR.send(this$titleJLabel, "jm_setText_1", "Keyboard Input Options")
        JR.send(this$addKeyJLabel, "jm_setText_1", "Add Key:")
        JR.send(this$keyNameJComboBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_keyNameJComboBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$timeJTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$holdTimeJLabel, "jm_setText_1", "Hold Time (ms):")
        JR.send(this$inputTypeJLabel, "jm_setText_1", "Input Type:")
        JR.send(this$delayJTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$delayBetweenJLabel, "jm_setText_1", "Delay Between Keys (ms):")
        JR.send(this$testJLabel, "jm_setText_1", "Text:")
        JR.send(this$textJTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$pressJRadioButton, "jm_setText_1", "Press")
        JR.send(this$pressJRadioButton, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$pressJRadioButton, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$pressJRadioButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_pressJRadioButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$releaseJRadioButton, "jm_setText_1", "Release")
        JR.send(this$releaseJRadioButton, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$releaseJRadioButton, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$releaseJRadioButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_releaseJRadioButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$normalJRadioButton, "jm_setSelected_1", TRUE)
        JR.send(this$normalJRadioButton, "jm_setText_1", "Normal")
        JR.send(this$normalJRadioButton, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$normalJRadioButton, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$normalJRadioButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_normalJRadioButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$simultaneousJRadioButton, "jm_setSelected_1", TRUE)
        JR.send(this$simultaneousJRadioButton, "jm_setText_1", "Simultaneous")
        JR.send(this$simultaneousJRadioButton, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$simultaneousJRadioButton, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$simultaneousJRadioButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_simultaneousJRadioButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$sequenceJRadioButton, "jm_setText_1", "Sequence")
        JR.send(this$sequenceJRadioButton, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$sequenceJRadioButton, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$sequenceJRadioButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_sequenceJRadioButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$okJButton, "jm_setText_1", "OK")
        JR.send(this$okJButton, "jm_setHorizontalTextPosition_1", SwingConstants.jstatic_CENTER())
        JR.send(this$okJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jPanel1, "jm_add_1", this$okJButton)
        JR.send(this$keyIntegerJComboBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_keyIntegerJComboBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        keyActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$keyActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$keyActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", keyActionJDialogLayout)
        JR.send(keyActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), FALSE), "jm_addComponent_4", this$addKeyJLabel, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$inputTypeJLabel, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addComponent_4", this$inputAutomationTypeJComboBox, 0, 148, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$textJTextField, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 148, Short.jstatic_MAX_VALUE()), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$keyNameJComboBox, 0, 101, Short.jstatic_MAX_VALUE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$keyIntegerJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE())))), "jm_addComponent_4", this$testJLabel, GroupLayout.jstatic_PREFERRED_SIZE(), 60, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$normalJRadioButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$pressJRadioButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$releaseJRadioButton), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 48, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$holdTimeJLabel), "jm_addGap_3", 22, 22, 22), "jm_addComponent_4", this$timeJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 113, Short.jstatic_MAX_VALUE())), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$delayBetweenJLabel), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 15, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$delayJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 68, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$simultaneousJRadioButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$sequenceJRadioButton))), "jm_addContainerGap_0")), "jm_addComponent_5", this$titleJLabel, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 229, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_DEFAULT_SIZE(), 229, Short.jstatic_MAX_VALUE()))
        JR.send(keyActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$titleJLabel), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$inputTypeJLabel), "jm_addComponent_4", this$inputAutomationTypeJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$addKeyJLabel), "jm_addComponent_4", this$keyIntegerJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$keyNameJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$testJLabel), "jm_addComponent_4", this$textJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$pressJRadioButton), "jm_addComponent_1", this$normalJRadioButton), "jm_addComponent_1", this$releaseJRadioButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$holdTimeJLabel), "jm_addComponent_4", this$timeJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$delayBetweenJLabel), "jm_addComponent_4", this$delayJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(keyActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$simultaneousJRadioButton), "jm_addComponent_1", this$sequenceJRadioButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addContainerGap_0")))
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(100, 0))
        JR.send(this$keyActionJButton, "jm_setText_1", "Edit")
        JR.send(this$keyActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("KeyboardActionScriptInputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_keyActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Key:")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 49, Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$keyActionJButton)))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$keyActionJButton)))
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_initComponents_0", KeyboardActionScriptInputJPanel.jvm_initComponents_0)

KeyboardActionScriptInputJPanel.jvm_prependText_1 <- function(this, integer) {
        if (!is.null(integer)) {
            newKey <- JR.concat(JR.str(JR.concat("&#", JR.str(JR.toString(integer)))), ";")
            JR.send(this$textJTextField, "jm_setText_1", JR.concat(JR.str(newKey), JR.str(JR.send(this$textJTextField, "jm_getText_0"))))
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_prependText_1", KeyboardActionScriptInputJPanel.jvm_prependText_1)

KeyboardActionScriptInputJPanel.jvm_keyIntegerJComboBoxActionPerformed_1 <- function(this, evt) {
        JR.send(this$keyIntegerJComboBox, "jm_getSelectedIndex_0")
        JR.send(this$keyNameJComboBox, "jm_setSelectedIndex_1", JR.send(this$keyIntegerJComboBox, "jm_getSelectedIndex_0"))
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_keyIntegerJComboBoxActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_keyIntegerJComboBoxActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_sequenceJRadioButtonActionPerformed_1 <- function(this, evt) {
        if (JR.send(this$sequenceJRadioButton, "jm_isSelected_0")) {
            JR.send(this$delayJTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ONE"))
            JR.send(this$simultaneousJRadioButton, "jm_setSelected_1", FALSE)
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_sequenceJRadioButtonActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_sequenceJRadioButtonActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_simultaneousJRadioButtonActionPerformed_1 <- function(this, evt) {
        if (JR.send(this$simultaneousJRadioButton, "jm_isSelected_0")) {
            JR.send(this$delayJTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
            JR.send(this$sequenceJRadioButton, "jm_setSelected_1", FALSE)
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_simultaneousJRadioButtonActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_simultaneousJRadioButtonActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_keyNameJComboBoxActionPerformed_1 <- function(this, evt) {
        integer <- JR.send(this, "jm_getSelectedKey_0")
        JR.send(this, "jm_prependText_1", integer)
        JR.send(this$keyIntegerJComboBox, "jm_setSelectedIndex_1", JR.send(this$keyNameJComboBox, "jm_getSelectedIndex_0"))
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_keyNameJComboBoxActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_keyNameJComboBoxActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_okJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_update_0")
            JR.send(JR.send(this, "jm_getKeyActionJDialog_0"), "jm_setVisible_1", FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "okButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_okJButtonActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_okJButtonActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_keyActionJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getKeyActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_keyActionJButtonActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_keyActionJButtonActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_normalJRadioButtonActionPerformed_1 <- function(this, evt) {
        if (JR.send(this$normalJRadioButton, "jm_isSelected_0")) {
            JR.send(this$keyActionScriptInputInterface, "jm_setNormal_0")
            JR.send(this$pressJRadioButton, "jm_setSelected_1", FALSE)
            JR.send(this$releaseJRadioButton, "jm_setSelected_1", FALSE)
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_normalJRadioButtonActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_normalJRadioButtonActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_releaseJRadioButtonActionPerformed_1 <- function(this, evt) {
        if (JR.send(this$releaseJRadioButton, "jm_isSelected_0")) {
            JR.send(this$keyActionScriptInputInterface, "jm_setRelease_1", TRUE)
            JR.send(this$keyActionScriptInputInterface, "jm_setPress_1", FALSE)
            JR.send(this$pressJRadioButton, "jm_setSelected_1", FALSE)
            JR.send(this$normalJRadioButton, "jm_setSelected_1", FALSE)
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_releaseJRadioButtonActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_releaseJRadioButtonActionPerformed_1)

KeyboardActionScriptInputJPanel.jvm_pressJRadioButtonActionPerformed_1 <- function(this, evt) {
        if (JR.send(this$pressJRadioButton, "jm_isSelected_0")) {
            JR.send(this$keyActionScriptInputInterface, "jm_setPress_1", TRUE)
            JR.send(this$keyActionScriptInputInterface, "jm_setRelease_1", FALSE)
            JR.send(this$releaseJRadioButton, "jm_setSelected_1", FALSE)
            JR.send(this$normalJRadioButton, "jm_setSelected_1", FALSE)
        }
}
JR.defineMethod(KeyboardActionScriptInputJPanel.jclass, "jm_pressJRadioButtonActionPerformed_1", KeyboardActionScriptInputJPanel.jvm_pressJRadioButtonActionPerformed_1)



