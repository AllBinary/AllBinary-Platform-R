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
# package org.allbinary.input.automation.module.generic.configuration

GenericModuleConfigurationJPanel.jclass <- JR.newClass("GenericModuleConfigurationJPanel", function() JPanel.jclass, function() list(GenericModuleConfigurationInterface.jclass),
    list(logUtil = NULL, stringUtil = NULL, commonStrings = NULL, genericProfiles = NULL, selectedGenericProfile = NULL, blankGenericProfileActionsJPanel = NULL, buttonGroup2 = NULL, captureComparisonJCheckBox = NULL, captureMotionAnalysisJCheckBox = NULL, deleteProfileJButton = NULL, genericJTabbedPane = NULL, genericProfilesJList = NULL, genericProfilesJPanel = NULL, genericProfilesJScrollPane = NULL, jLabel1 = NULL, jLabel2 = NULL, jLabel3 = NULL, jPanel1 = NULL, newProfileJButton = NULL, newProfileJDialog = NULL, newProfileNameJLabel = NULL, newProfileNameJTextField = NULL, okNewProfileJButton = NULL, savedCaptureJRadioButton = NULL, screenCaptureJRadioButton = NULL), FALSE)
GenericModuleConfigurationJPanel.jclinitDone <- FALSE
GenericModuleConfigurationJPanel.jclinit <- function() {
    if (!GenericModuleConfigurationJPanel.jclinitDone) {
        GenericModuleConfigurationJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GenericModuleConfigurationJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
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
}

GenericModuleConfigurationJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    GenericModuleConfigurationJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        JR.send(this, "jm_setGenericProfiles_1", GenericProfiles.jnew_1(GenericProfiles.jstatic_DEFAULT_FILE()))
        JR.send(this, "jm_selectFirstElement_0")
    invisible(this)
}
GenericModuleConfigurationJPanel.jnew_0 <- function() { this <- JR.newObject(GenericModuleConfigurationJPanel.jclass); GenericModuleConfigurationJPanel.jinit_0(this); this }

GenericModuleConfigurationJPanel.jvm_initComponents_0 <- function(this) {
        this$newProfileJDialog <- JDialog.jnew_0()
        this$okNewProfileJButton <- JButton.jnew_0()
        this$newProfileNameJLabel <- JLabel.jnew_0()
        this$newProfileNameJTextField <- JTextField.jnew_0()
        this$buttonGroup2 <- ButtonGroup.jnew_0()
        this$genericJTabbedPane <- JTabbedPane.jnew_0()
        this$genericProfilesJPanel <- JPanel.jnew_0()
        this$genericProfilesJScrollPane <- JScrollPane.jnew_0()
        this$genericProfilesJList <- JList.jnew_0()
        this$newProfileJButton <- JButton.jnew_0()
        this$deleteProfileJButton <- JButton.jnew_0()
        this$jPanel1 <- JPanel.jnew_0()
        this$screenCaptureJRadioButton <- JRadioButton.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$savedCaptureJRadioButton <- JRadioButton.jnew_0()
        this$captureMotionAnalysisJCheckBox <- JCheckBox.jnew_0()
        this$captureComparisonJCheckBox <- JCheckBox.jnew_0()
        this$jLabel3 <- JLabel.jnew_0()
        this$blankGenericProfileActionsJPanel <- JPanel.jnew_0()
        JR.send(this$newProfileJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(250, 150))
        JR.send(this$newProfileJDialog, "jm_setResizable_1", FALSE)
        JR.send(this$okNewProfileJButton, "jm_setText_1", "Ok")
        JR.send(this$okNewProfileJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okNewProfileJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$newProfileNameJLabel, "jm_setText_1", "New Profile Name")
        newProfileJDialogLayout <- GroupLayout.jnew_1(JR.send(this$newProfileJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$newProfileJDialog, "jm_getContentPane_0"), "jm_setLayout_1", newProfileJDialogLayout)
        JR.send(newProfileJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(newProfileJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(newProfileJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 80, 80, 80), "jm_addComponent_1", this$newProfileNameJLabel)), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 30, 30, 30), "jm_addComponent_4", this$newProfileNameJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 180, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGroup_1", JR.send(JR.send(JR.send(newProfileJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 100, 100, 100), "jm_addComponent_1", this$okNewProfileJButton))), "jm_addContainerGap_2", 35, Short.jstatic_MAX_VALUE())))
        JR.send(newProfileJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(newProfileJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(newProfileJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 10, 10, 10), "jm_addComponent_1", this$newProfileNameJLabel), "jm_addGap_3", 16, 16, 16), "jm_addComponent_4", this$newProfileNameJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addGap_3", 20, 20, 20), "jm_addComponent_1", this$okNewProfileJButton)))
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(400, 300))
        JR.send(this, "jm_setPreferredSize_1", Dimension.jnew_2(700, 700))
        JR.send(this$genericJTabbedPane, "jm_setToolTipText_1", JR.get(this$stringUtil, "EMPTY_STRING"))
        JR.send(this$genericJTabbedPane, "jm_setMinimumSize_1", Dimension.jnew_2(800, 600))
        JR.send(this$genericProfilesJPanel, "jm_setMinimumSize_1", Dimension.jnew_2(400, 300))
        JR.send(this$genericProfilesJPanel, "jm_setPreferredSize_1", Dimension.jnew_2(0, 0))
        JR.send(this$genericProfilesJList, "jm_addListSelectionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ListSelectionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_valueChanged_1", function(this, evt) {
                JR.send(this, "jm_genericProfilesJListValueChanged_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ListSelectionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$genericProfilesJScrollPane, "jm_setViewportView_1", this$genericProfilesJList)
        JR.send(this$newProfileJButton, "jm_setText_1", "New")
        JR.send(this$newProfileJButton, "jm_setToolTipText_1", "Creates a new profile")
        JR.send(this$newProfileJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_newProfileJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$deleteProfileJButton, "jm_setText_1", "Delete")
        JR.send(this$deleteProfileJButton, "jm_setToolTipText_1", "Deletes the selected profile")
        JR.send(this$deleteProfileJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_deleteProfileJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jPanel1, "jm_setPreferredSize_1", Dimension.jnew_2(1000, 100))
        JR.send(this$screenCaptureJRadioButton, "jm_setText_1", "Screen Captures")
        JR.send(this$screenCaptureJRadioButton, "jm_setToolTipText_1", "Records the screen into memory for logical processing")
        JR.send(this$screenCaptureJRadioButton, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$screenCaptureJRadioButton, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$screenCaptureJRadioButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_screenCaptureJRadioButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Profile Options")
        JR.send(this$jLabel2, "jm_setText_1", "Process From:")
        JR.send(this$savedCaptureJRadioButton, "jm_setText_1", "Saved Images")
        JR.send(this$savedCaptureJRadioButton, "jm_setToolTipText_1", "Loads images from files for logical processing.  Usually for debugging your profile actions")
        JR.send(this$savedCaptureJRadioButton, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$savedCaptureJRadioButton, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$savedCaptureJRadioButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_savedCaptureJRadioButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$captureMotionAnalysisJCheckBox, "jm_setText_1", "Motion Analysis")
        JR.send(this$captureMotionAnalysisJCheckBox, "jm_setToolTipText_1", "Uses image comparison and contraints to locate moving objects")
        JR.send(this$captureMotionAnalysisJCheckBox, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$captureMotionAnalysisJCheckBox, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$captureMotionAnalysisJCheckBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_captureMotionAnalysisJCheckBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$captureComparisonJCheckBox, "jm_setText_1", "Comparison")
        JR.send(this$captureComparisonJCheckBox, "jm_setToolTipText_1", "Compares the last two input images for multi image logic")
        JR.send(this$captureComparisonJCheckBox, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$captureComparisonJCheckBox, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$captureComparisonJCheckBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("GenericModuleConfigurationJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_captureComparisonJCheckBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel3, "jm_setText_1", "Image Processing:")
        JR.send(this$jLabel3, "jm_setToolTipText_1", "Turns on/off various extended image processing")
        jPanel1Layout <- GroupLayout.jnew_1(this$jPanel1)
        JR.send(this$jPanel1, "jm_setLayout_1", jPanel1Layout)
        JR.send(jPanel1Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$screenCaptureJRadioButton), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$jLabel2), "jm_addComponent_1", this$savedCaptureJRadioButton), "jm_addComponent_1", this$captureMotionAnalysisJCheckBox), "jm_addComponent_1", this$captureComparisonJCheckBox), "jm_addComponent_1", this$jLabel3)), "jm_addContainerGap_2", 22, Short.jstatic_MAX_VALUE())))
        JR.send(jPanel1Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel2), "jm_addGap_3", 7, 7, 7), "jm_addComponent_1", this$screenCaptureJRadioButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$savedCaptureJRadioButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel3), "jm_addGap_3", 7, 7, 7), "jm_addComponent_1", this$captureComparisonJCheckBox), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$captureMotionAnalysisJCheckBox), "jm_addContainerGap_2", 106, Short.jstatic_MAX_VALUE())))
        genericProfilesJPanelLayout <- GroupLayout.jnew_1(this$genericProfilesJPanel)
        JR.send(this$genericProfilesJPanel, "jm_setLayout_1", genericProfilesJPanelLayout)
        JR.send(genericProfilesJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(genericProfilesJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(genericProfilesJPanelLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(genericProfilesJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(genericProfilesJPanelLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$newProfileJButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$deleteProfileJButton)), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(genericProfilesJPanelLayout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$genericProfilesJScrollPane, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_DEFAULT_SIZE(), 119, Short.jstatic_MAX_VALUE()))), "jm_addContainerGap_0")))
        JR.send(genericProfilesJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(genericProfilesJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(genericProfilesJPanelLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(genericProfilesJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$newProfileJButton), "jm_addComponent_1", this$deleteProfileJButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(genericProfilesJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_DEFAULT_SIZE(), 246, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$genericProfilesJScrollPane, GroupLayout.jstatic_DEFAULT_SIZE(), 246, Short.jstatic_MAX_VALUE()))))
        JR.send(this$genericJTabbedPane, "jm_addTab_2", "Profiles", this$genericProfilesJPanel)
        blankGenericProfileActionsJPanelLayout <- GroupLayout.jnew_1(this$blankGenericProfileActionsJPanel)
        JR.send(this$blankGenericProfileActionsJPanel, "jm_setLayout_1", blankGenericProfileActionsJPanelLayout)
        JR.send(blankGenericProfileActionsJPanelLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(blankGenericProfileActionsJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 395, Short.jstatic_MAX_VALUE()))
        JR.send(blankGenericProfileActionsJPanelLayout, "jm_setVerticalGroup_1", JR.send(JR.send(blankGenericProfileActionsJPanelLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 275, Short.jstatic_MAX_VALUE()))
        JR.send(this$genericJTabbedPane, "jm_addTab_2", "Actions", this$blankGenericProfileActionsJPanel)
        JR.send(this, "jm_add_1", this$genericJTabbedPane)
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_initComponents_0", GenericModuleConfigurationJPanel.jvm_initComponents_0)

GenericModuleConfigurationJPanel.jvm_savedCaptureJRadioButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            if (JR.send(this$savedCaptureJRadioButton, "jm_isSelected_0")) {
                JR.send(this$logUtil, "jm_putF_3", "Selected", this, "savedCaptureJRadioButtonActionPerformed")
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_add_1", GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE())
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_remove_1", GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE())
                JR.send(this$screenCaptureJRadioButton, "jm_setSelected_1", FALSE)
                JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_save_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "savedCaptureJRadioButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_savedCaptureJRadioButtonActionPerformed_1", GenericModuleConfigurationJPanel.jvm_savedCaptureJRadioButtonActionPerformed_1)

GenericModuleConfigurationJPanel.jvm_screenCaptureJRadioButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            if (JR.send(this$screenCaptureJRadioButton, "jm_isSelected_0")) {
                JR.send(this$logUtil, "jm_putF_3", "Selected", this, "screenCaptureJRadioButtonActionPerformed")
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_add_1", GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE())
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_remove_1", GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE())
                JR.send(this$savedCaptureJRadioButton, "jm_setSelected_1", FALSE)
                JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_save_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "screenCaptureJRadioButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_screenCaptureJRadioButtonActionPerformed_1", GenericModuleConfigurationJPanel.jvm_screenCaptureJRadioButtonActionPerformed_1)

GenericModuleConfigurationJPanel.jvm_captureMotionAnalysisJCheckBoxActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            if (JR.send(this$captureMotionAnalysisJCheckBox, "jm_isSelected_0")) {
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_add_1", GenericProfileDataWorkerType.jstatic_MOTION())
            } else {
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_remove_1", GenericProfileDataWorkerType.jstatic_MOTION())
            }
            JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_save_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "captureComparisonJCheckBoxActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_captureMotionAnalysisJCheckBoxActionPerformed_1", GenericModuleConfigurationJPanel.jvm_captureMotionAnalysisJCheckBoxActionPerformed_1)

GenericModuleConfigurationJPanel.jvm_captureComparisonJCheckBoxActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            if (JR.send(this$captureComparisonJCheckBox, "jm_isSelected_0")) {
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_add_1", GenericProfileDataWorkerType.jstatic_COMPARISON())
            } else {
                JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_remove_1", GenericProfileDataWorkerType.jstatic_COMPARISON())
            }
            JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_save_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "captureComparisonJCheckBoxActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_captureComparisonJCheckBoxActionPerformed_1", GenericModuleConfigurationJPanel.jvm_captureComparisonJCheckBoxActionPerformed_1)

GenericModuleConfigurationJPanel.jvm_updateProfileUI_1 <- function(this, profileNameString) {
        JR.send(JR.send(this, "jm_getBlankGenericProfileActionsJPanel_0"), "jm_removeAll_0")
        if (!is.null(profileNameString)) {
            genericProfileActionsJPanel <- GenericProfileActionsJPanel.jnew_0()
            JR.send(this, "jm_setSelectedGenericProfile_1", JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_get_1", profileNameString))
            JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_setGenericProfileActions_1", GenericProfileActions.jnew_2(genericProfileActionsJPanel, profileNameString))
            JR.send(genericProfileActionsJPanel, "jm_setGenericProfileActions_1", JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_getGenericProfileActions_0"))
            JR.send(genericProfileActionsJPanel, "jm_selectFirstElement_0")
            layout <- JR.send(JR.send(this, "jm_getBlankGenericProfileActionsJPanel_0"), "jm_getLayout_0")
            JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 395, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", genericProfileActionsJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
            JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 256, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", genericProfileActionsJPanel, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))
            JR.send(this, "jm_updateProfileOptions_0")
            JR.send(this$logUtil, "jm_putF_3", "Setting Configuration Profile JPanel", this, "updateProfileUI")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Null Configuration Profile", this, "updateProfileUI")
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_updateProfileUI_1", GenericModuleConfigurationJPanel.jvm_updateProfileUI_1)

GenericModuleConfigurationJPanel.jvm_selectFirstElement_0 <- function(this) {
        JR.send(this$genericProfilesJList, "jm_setModel_1", JR.send(JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_getDefaultListModelHelper_0"), "jm_getListModel_0"))
        if (JR.send(JR.send(this$genericProfilesJList, "jm_getModel_0"), "jm_getSize_0") > 0) {
            JR.send(this$genericProfilesJList, "jm_setSelectedValue_2", JR.send(JR.send(this$genericProfilesJList, "jm_getModel_0"), "jm_getElementAt_1", 0), TRUE)
            JR.send(this, "jm_updateProfileUI_1", JR.send(JR.send(this$genericProfilesJList, "jm_getModel_0"), "jm_getElementAt_1", 0))
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_selectFirstElement_0", GenericModuleConfigurationJPanel.jvm_selectFirstElement_0)

GenericModuleConfigurationJPanel.jvm_updateProfileOptions_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "updateProfileOptions")
        genericProfile <- JR.send(this, "jm_getSelectedGenericProfile_0")
        vector <- JR.send(genericProfile, "jm_getGenericProfileDataWorkerTypeVector_0")
        JR.send(this$screenCaptureJRadioButton, "jm_setSelected_1", FALSE)
        JR.send(this$savedCaptureJRadioButton, "jm_setSelected_1", FALSE)
        JR.send(this$captureComparisonJCheckBox, "jm_setSelected_1", FALSE)
        JR.send(this$captureMotionAnalysisJCheckBox, "jm_setSelected_1", FALSE)
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            genericProfileDataWorkerType <- JR.send(vector, "jm_get_1", index)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.send(genericProfile, "jm_getName_0")), " has GenericProfileDataWorkerType: ")), JR.str(JR.toString(genericProfileDataWorkerType))), this, "updateProfileOptions")
            if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE())) {
                JR.send(this$logUtil, "jm_putF_3", "Screen Capture Selected", this, "updateProfileOptions")
                JR.send(this$screenCaptureJRadioButton, "jm_setSelected_1", TRUE)
            } else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE())) {
                JR.send(this$logUtil, "jm_putF_3", "Saved Capture Selected", this, "updateProfileOptions")
                JR.send(this$savedCaptureJRadioButton, "jm_setSelected_1", TRUE)
            } else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_COMPARISON())) {
                JR.send(this$logUtil, "jm_putF_3", "Checking Comparison Box", this, "updateProfileOptions")
                JR.send(this$captureComparisonJCheckBox, "jm_setSelected_1", TRUE)
            } else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.jstatic_MOTION())) {
                JR.send(this$logUtil, "jm_putF_3", "Checking Motion Box", this, "updateProfileOptions")
                JR.send(this$captureMotionAnalysisJCheckBox, "jm_setSelected_1", TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        if (!JR.send(this$screenCaptureJRadioButton, "jm_isSelected_0") && !JR.send(this$savedCaptureJRadioButton, "jm_isSelected_0")) {
            JR.send(this$screenCaptureJRadioButton, "jm_setSelected_1", TRUE)
            JR.send(JR.send(this, "jm_getSelectedGenericProfile_0"), "jm_add_1", GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE())
        }
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, "updateProfileOptions")
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_updateProfileOptions_0", GenericModuleConfigurationJPanel.jvm_updateProfileOptions_0)

GenericModuleConfigurationJPanel.jvm_getBlankGenericProfileActionsJPanel_0 <- function(this) {
        return(this$blankGenericProfileActionsJPanel)
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_getBlankGenericProfileActionsJPanel_0", GenericModuleConfigurationJPanel.jvm_getBlankGenericProfileActionsJPanel_0)

GenericModuleConfigurationJPanel.jvm_setBlankGenericProfileActionsJPanel_1 <- function(this, blankGenericProfileActionsJPanel) {
        this$blankGenericProfileActionsJPanel <- blankGenericProfileActionsJPanel
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_setBlankGenericProfileActionsJPanel_1", GenericModuleConfigurationJPanel.jvm_setBlankGenericProfileActionsJPanel_1)

GenericModuleConfigurationJPanel.jvm_getGenericProfiles_0 <- function(this) {
        return(this$genericProfiles)
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_getGenericProfiles_0", GenericModuleConfigurationJPanel.jvm_getGenericProfiles_0)

GenericModuleConfigurationJPanel.jvm_setGenericProfiles_1 <- function(this, genericProfiles) {
        this$genericProfiles <- genericProfiles
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_setGenericProfiles_1", GenericModuleConfigurationJPanel.jvm_setGenericProfiles_1)

GenericModuleConfigurationJPanel.jvm_getSelectedGenericProfile_0 <- function(this) {
        return(this$selectedGenericProfile)
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_getSelectedGenericProfile_0", GenericModuleConfigurationJPanel.jvm_getSelectedGenericProfile_0)

GenericModuleConfigurationJPanel.jvm_setSelectedGenericProfile_1 <- function(this, selectedGenericProfile) {
        this$selectedGenericProfile <- selectedGenericProfile
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_setSelectedGenericProfile_1", GenericModuleConfigurationJPanel.jvm_setSelectedGenericProfile_1)

GenericModuleConfigurationJPanel.jvm_genericProfilesJListValueChanged_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            profileNameString <- JR.send(this$genericProfilesJList, "jm_getSelectedValue_0")
            JR.send(this, "jm_updateProfileUI_1", profileNameString)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "genericProfilesJListValueChanged", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_genericProfilesJListValueChanged_1", GenericModuleConfigurationJPanel.jvm_genericProfilesJListValueChanged_1)

GenericModuleConfigurationJPanel.jvm_deleteProfileJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(this$genericProfilesJList, "jm_getSelectedValues_0")
            {
                index <- 0
                while (index < JR.alength(anyType)) {
                nextSelectedValueString <- JR.aget(anyType, index)
                JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_remove_1", nextSelectedValueString)
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_selectFirstElement_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "deleteProfileJButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_deleteProfileJButtonActionPerformed_1", GenericModuleConfigurationJPanel.jvm_deleteProfileJButtonActionPerformed_1)

GenericModuleConfigurationJPanel.jvm_okNewProfileJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            newProfileName <- JR.send(this$newProfileNameJTextField, "jm_getText_0")
            JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_add_1", newProfileName)
            JR.send(this$genericProfilesJList, "jm_setModel_1", JR.send(JR.send(JR.send(this, "jm_getGenericProfiles_0"), "jm_getDefaultListModelHelper_0"), "jm_getListModel_0"))
            JR.send(this$genericProfilesJList, "jm_setSelectedValue_2", newProfileName, TRUE)
            JR.send(this$newProfileJDialog, "jm_setVisible_1", FALSE)
            JR.send(this, "jm_updateProfileUI_1", newProfileName)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "okNewProfileJButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_okNewProfileJButtonActionPerformed_1", GenericModuleConfigurationJPanel.jvm_okNewProfileJButtonActionPerformed_1)

GenericModuleConfigurationJPanel.jvm_newProfileJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this$newProfileJDialog, "jm_setVisible_1", TRUE)
}
JR.defineMethod(GenericModuleConfigurationJPanel.jclass, "jm_newProfileJButtonActionPerformed_1", GenericModuleConfigurationJPanel.jvm_newProfileJButtonActionPerformed_1)



