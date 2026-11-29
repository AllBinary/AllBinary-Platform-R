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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

ImageActionScriptOutputJPanel.jclass <- JR.newClass("ImageActionScriptOutputJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, capturedImageActionScriptOutputInterface = NULL, capturedImageActionJButton = NULL, capturedImageActionJDialog = NULL, displayJCheckBox = NULL, itemTypesJList = NULL, jLabel1 = NULL, jScrollPane1 = NULL, okJButton = NULL, saveJCheckBox = NULL, titleJLabel = NULL), FALSE)
ImageActionScriptOutputJPanel.jclinitDone <- FALSE
ImageActionScriptOutputJPanel.jclinit <- function() {
    if (!ImageActionScriptOutputJPanel.jclinitDone) {
        ImageActionScriptOutputJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageActionScriptOutputJPanel.jfields <- function(this) {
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
}

ImageActionScriptOutputJPanel.jinit_1 <- function(this, capturedImageActionScriptOutputInterface) {
    JPanel.jinit_0(this)
    ImageActionScriptOutputJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
        this$capturedImageActionScriptOutputInterface <- capturedImageActionScriptOutputInterface
        JR.send(this, "jm_set_0")
    invisible(this)
}
ImageActionScriptOutputJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(ImageActionScriptOutputJPanel.jclass); ImageActionScriptOutputJPanel.jinit_1(this, jp1); this }

ImageActionScriptOutputJPanel.jvm_set_0 <- function(this) {
        JR.send(this, "jm_setImageTypeJlistModel_0")
        imageTypes <- JR.send(this$capturedImageActionScriptOutputInterface, "jm_getImageTypes_0")
        vector <- JR.send(imageTypes, "jm_getVector_0")
        selectedArray <- JR.newArray(0, JR.send(vector, "jm_size_0"))
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            imageType <- JR.send(vector, "jm_get_1", index)
            JR.aset(selectedArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, JR.send(imageType, "jm_getIndex_0"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$itemTypesJList, "jm_setSelectedIndices_1", selectedArray)
        if (JR.send(this$capturedImageActionScriptOutputInterface, "jm_isSaved_0")) {
            JR.send(this$saveJCheckBox, "jm_setSelected_1", TRUE)
        }
        if (JR.send(this$capturedImageActionScriptOutputInterface, "jm_isSaved_0")) {
            JR.send(this$displayJCheckBox, "jm_setSelected_1", TRUE)
        }
        JR.send(this$capturedImageActionScriptOutputInterface, "jm_log_0")
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_set_0", ImageActionScriptOutputJPanel.jvm_set_0)

ImageActionScriptOutputJPanel.jvm_update_0 <- function(this) {
        anyType <- JR.send(this$itemTypesJList, "jm_getSelectedValues_0")
        imageTypes <- ImageTypes.jm_valueOf_1(anyType)
        JR.send(this$capturedImageActionScriptOutputInterface, "jm_setImageTypes_1", imageTypes)
        if (JR.send(this$saveJCheckBox, "jm_isSelected_0")) {
            JR.send(this$capturedImageActionScriptOutputInterface, "jm_setSaved_1", TRUE)
        } else {
            JR.send(this$capturedImageActionScriptOutputInterface, "jm_setSaved_1", FALSE)
        }
        if (JR.send(this$displayJCheckBox, "jm_isSelected_0")) {
            JR.send(this$capturedImageActionScriptOutputInterface, "jm_setDisplay_1", TRUE)
        } else {
            JR.send(this$capturedImageActionScriptOutputInterface, "jm_setDisplay_1", FALSE)
        }
        JR.send(this$capturedImageActionScriptOutputInterface, "jm_log_0")
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_update_0", ImageActionScriptOutputJPanel.jvm_update_0)

ImageActionScriptOutputJPanel.jvm_setImageTypeJlistModel_0 <- function(this) {
        defaultListModel <- DefaultListModel.jnew_0()
        vector <- InputImageType.jm_getAllAsVector_0()
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            imageType <- JR.send(vector, "jm_get_1", index)
            JR.send(defaultListModel, "jm_addElement_1", JR.send(imageType, "jm_getName_0"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$itemTypesJList, "jm_setModel_1", defaultListModel)
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_setImageTypeJlistModel_0", ImageActionScriptOutputJPanel.jvm_setImageTypeJlistModel_0)

ImageActionScriptOutputJPanel.jvm_getCapturedImageActionJDialog_0 <- function(this) {
        return(this$capturedImageActionJDialog)
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_getCapturedImageActionJDialog_0", ImageActionScriptOutputJPanel.jvm_getCapturedImageActionJDialog_0)

ImageActionScriptOutputJPanel.jvm_setCapturedImageActionJDialog_1 <- function(this, capturedImageActionJDialog) {
        this$capturedImageActionJDialog <- capturedImageActionJDialog
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_setCapturedImageActionJDialog_1", ImageActionScriptOutputJPanel.jvm_setCapturedImageActionJDialog_1)

ImageActionScriptOutputJPanel.jvm_initComponents_0 <- function(this) {
        this$capturedImageActionJDialog <- JDialog.jnew_0()
        this$titleJLabel <- JLabel.jnew_0()
        this$okJButton <- JButton.jnew_0()
        this$saveJCheckBox <- JCheckBox.jnew_0()
        this$displayJCheckBox <- JCheckBox.jnew_0()
        this$jScrollPane1 <- JScrollPane.jnew_0()
        this$itemTypesJList <- JList.jnew_0()
        this$capturedImageActionJButton <- JButton.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$capturedImageActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(250, 250))
        JR.send(this$titleJLabel, "jm_setText_1", "Image Output Options")
        JR.send(this$okJButton, "jm_setText_1", "OK")
        JR.send(this$okJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageActionScriptOutputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$saveJCheckBox, "jm_setText_1", "Save To File")
        JR.send(this$saveJCheckBox, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$saveJCheckBox, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$displayJCheckBox, "jm_setText_1", "Display")
        JR.send(this$displayJCheckBox, "jm_setBorder_1", BorderFactory.jm_createEmptyBorder_4(0, 0, 0, 0))
        JR.send(this$displayJCheckBox, "jm_setMargin_1", Insets.jnew_4(0, 0, 0, 0))
        JR.send(this$displayJCheckBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageActionScriptOutputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_displayJCheckBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$itemTypesJList, "jm_setModel_1", local({
            jaclass <- JR.newClass("ImageActionScriptOutputJPanel$Anonymous", function() AbstractListModel.jclass, function() list(), list(), FALSE)
                strings <- NULL
            JR.defineMethod(jaclass, "jm_getSize_0", function(this) {
                return(JR.alength(strings))
})
            JR.defineMethod(jaclass, "jm_getElementAt_1", function(this, i) {
                return(JR.aget(strings, i))
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            AbstractListModel.jinit_0(jself)
                strings <- JR.arrayOf(list(), "Item 1", "Item 2", "Item 3", "Item 4", "Item 5")
            jself
        }))
        JR.send(this$jScrollPane1, "jm_setViewportView_1", this$itemTypesJList)
        capturedImageActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$capturedImageActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$capturedImageActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", capturedImageActionJDialogLayout)
        JR.send(capturedImageActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 61, 61, 61), "jm_addComponent_1", this$titleJLabel)), "jm_addGroup_1", JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$displayJCheckBox), "jm_addComponent_2", this$saveJCheckBox, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"))), "jm_addGroup_1", JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addGap_3", 84, 84, 84), "jm_addComponent_1", this$okJButton)))), "jm_addGroup_1", JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_4", this$jScrollPane1, GroupLayout.jstatic_DEFAULT_SIZE(), 216, Short.jstatic_MAX_VALUE()))), "jm_addContainerGap_0")))
        JR.send(capturedImageActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(capturedImageActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$titleJLabel), "jm_addGap_3", 5, 5, 5), "jm_addComponent_4", this$jScrollPane1, GroupLayout.jstatic_DEFAULT_SIZE(), 105, Short.jstatic_MAX_VALUE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$saveJCheckBox), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$displayJCheckBox), "jm_addGap_3", 9, 9, 9), "jm_addComponent_1", this$okJButton), "jm_addContainerGap_0")))
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(100, 0))
        JR.send(this$capturedImageActionJButton, "jm_setText_1", "Edit")
        JR.send(this$capturedImageActionJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageActionScriptOutputJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_capturedImageActionJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Capture Image:")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$capturedImageActionJButton)))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$capturedImageActionJButton)))
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_initComponents_0", ImageActionScriptOutputJPanel.jvm_initComponents_0)

ImageActionScriptOutputJPanel.jvm_displayJCheckBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_displayJCheckBoxActionPerformed_1", ImageActionScriptOutputJPanel.jvm_displayJCheckBoxActionPerformed_1)

ImageActionScriptOutputJPanel.jvm_okJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_update_0")
        JR.send(JR.send(this, "jm_getCapturedImageActionJDialog_0"), "jm_setVisible_1", FALSE)
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_okJButtonActionPerformed_1", ImageActionScriptOutputJPanel.jvm_okJButtonActionPerformed_1)

ImageActionScriptOutputJPanel.jvm_capturedImageActionJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getCapturedImageActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(ImageActionScriptOutputJPanel.jclass, "jm_capturedImageActionJButtonActionPerformed_1", ImageActionScriptOutputJPanel.jvm_capturedImageActionJButtonActionPerformed_1)



