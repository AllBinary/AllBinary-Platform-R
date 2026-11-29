# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.gui

SpriteSplitterImageJPanel.jclass <- JR.newClass("SpriteSplitterImageJPanel", function() JPanel.jclass, function() list(ImageProcessedVisitor.jclass),
    list(logUtil = NULL, commonStrings = NULL, commonSeps = NULL, imageStrings = NULL, imageProcessorInput = NULL, result = NULL, generateJButton = NULL, heightReductionTextField = NULL, increaseHeightTextField = NULL, increaseWidthTextField = NULL, jLabel1 = NULL, jLabel2 = NULL, jLabel3 = NULL, jLabel4 = NULL, jLabel5 = NULL, jLabel6 = NULL, jLabel7 = NULL, jLabel8 = NULL, jPanel1 = NULL, jPanel2 = NULL, spriteTypeJComboBox = NULL, totalAnimationsJComboBox = NULL, totalFramesJComboBox = NULL, widthReductionTextField = NULL, writeOverOriginalJCheckBox = NULL), FALSE)
SpriteSplitterImageJPanel.jclinitDone <- FALSE
SpriteSplitterImageJPanel.jclinit <- function() {
    if (!SpriteSplitterImageJPanel.jclinitDone) {
        SpriteSplitterImageJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpriteSplitterImageJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$imageStrings <- ImageStrings.jm_getInstance_0()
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

SpriteSplitterImageJPanel.jinit_1 <- function(this, imageProcessorInput) {
        JPanel.jinit_0(this)
        SpriteSplitterImageJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        this$imageProcessorInput <- imageProcessorInput
    invisible(this)
}
SpriteSplitterImageJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(SpriteSplitterImageJPanel.jclass); SpriteSplitterImageJPanel.jinit_1(this, jp1); this }

SpriteSplitterImageJPanel.jvm_process_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    spriteSplitterUtil <- SpriteSplitterUtil.jm_getInstance_0()
                    spriteType <- JR.send(JR.get(this, "spriteTypeJComboBox"), "jm_getSelectedItem_0")
                    totalFrames <- Integer.jm_valueOf_1(JR.send(JR.get(this, "totalFramesJComboBox"), "jm_getSelectedItem_0"))
                    totalAnimations <- Integer.jm_valueOf_1(JR.send(JR.get(this, "totalAnimationsJComboBox"), "jm_getSelectedItem_0"))
                    widthReduction <- Integer.jm_valueOf_1(JR.send(JR.get(this, "widthReductionTextField"), "jm_getText_0"))
                    heightReduction <- Integer.jm_valueOf_1(JR.send(JR.get(this, "heightReductionTextField"), "jm_getText_0"))
                    increaseWidth <- Integer.jm_valueOf_1(JR.send(JR.get(this, "increaseWidthTextField"), "jm_getText_0"))
                    increaseHeight <- Integer.jm_valueOf_1(JR.send(JR.get(this, "increaseHeightTextField"), "jm_getText_0"))
                    JR.send(spriteSplitterUtil, "jm_process_9", JR.send(this, "jm_getImageProcessorInput_0"), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, this$.jouter)
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    JR.send(logUtil, "jm_put_4", JR.get(JR.get(this, "commonStrings"), "EXCEPTION"), this, JR.get(JR.get(this, "commonStrings"), "RUN"), e)
                    } else JR.throw(jcaught1)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            Thread.jinit_0(jself)
            jself
        }), "jm_start_0")
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_process_0", SpriteSplitterImageJPanel.jvm_process_0)

SpriteSplitterImageJPanel.jvm_initComponents_0 <- function(this) {
        this$writeOverOriginalJCheckBox <- JCheckBox.jnew_0()
        this$widthReductionTextField <- JTextField.jnew_0()
        this$jLabel5 <- JLabel.jnew_0()
        this$jPanel1 <- local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() JPanel.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_paint_1", function(this, graphics) {
                if (!is.null(JR.get(this$.jouter, "result"))) {
                    JR.send(graphics, "jm_drawImage_6", JR.get(this$.jouter, "result"), 0, 0, JR.send(JR.get(this$.jouter, "result"), "jm_getWidth_1", NULL), JR.send(JR.get(this$.jouter, "result"), "jm_getHeight_1", NULL), NULL)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            JPanel.jinit_0(jself)
            jself
        })
        this$jLabel4 <- JLabel.jnew_0()
        this$jLabel6 <- JLabel.jnew_0()
        this$heightReductionTextField <- JTextField.jnew_0()
        this$generateJButton <- JButton.jnew_0()
        this$jPanel2 <- JPanel.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        this$totalFramesJComboBox <- JComboBox.jnew_0()
        size <- 70
        animationStringArray2 <- JR.newArray(NULL, JR.i32(size - 1))
        {
            index <- 1
            while (index < size) {
            JR.aset(animationStringArray2, JR.i32(index - 1), JR.str(index))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$totalFramesJComboBox, "jm_setModel_1", DefaultComboBoxModel.jnew_1(animationStringArray2))
        this$jLabel2 <- JLabel.jnew_0()
        this$totalAnimationsJComboBox <- JComboBox.jnew_0()
        animationStringArray <- JR.newArray(NULL, JR.i32(size - 1))
        {
            index <- 1
            while (index < size) {
            JR.aset(animationStringArray, JR.i32(index - 1), JR.str(index))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$totalAnimationsJComboBox, "jm_setModel_1", DefaultComboBoxModel.jnew_1(animationStringArray))
        this$jLabel3 <- JLabel.jnew_0()
        this$spriteTypeJComboBox <- JComboBox.jnew_0()
        JR.send(this$spriteTypeJComboBox, "jm_setModel_1", DefaultComboBoxModel.jnew_1(JR.arrayOf(list(), JR.get(SpriteSplitterUtil.jm_getInstance_0(), "DIRECTIONAL_ANIMATIONS"), JR.get(SpriteSplitterUtil.jm_getInstance_0(), "HORIZONTAL_ANIMATIONS"), JR.get(SpriteSplitterUtil.jm_getInstance_0(), "HORIZONTAL_SPRITE"))))
        this$jLabel7 <- JLabel.jnew_0()
        this$increaseWidthTextField <- JTextField.jnew_0()
        this$jLabel8 <- JLabel.jnew_0()
        this$increaseHeightTextField <- JTextField.jnew_0()
        JR.send(this$writeOverOriginalJCheckBox, "jm_setText_1", "Write Over Original")
        JR.send(this$writeOverOriginalJCheckBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_writeOverOriginalJCheckBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$widthReductionTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$widthReductionTextField, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_widthReductionTextFieldActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel5, "jm_setText_1", "Less Width:")
        JR.send(this$jLabel4, "jm_setText_1", "Results:")
        jPanel1Layout <- GroupLayout.jnew_1(this$jPanel1)
        JR.send(this$jPanel1, "jm_setLayout_1", jPanel1Layout)
        JR.send(jPanel1Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel4), "jm_addGap_3", 0, 0, Short.jstatic_MAX_VALUE())))
        JR.send(jPanel1Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel4), "jm_addGap_3", 0, 184, Short.jstatic_MAX_VALUE())))
        JR.send(this$jLabel6, "jm_setText_1", "Less Height:")
        JR.send(this$heightReductionTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$generateJButton, "jm_setText_1", "Generate")
        JR.send(this$generateJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Row Total:")
        JR.send(this$totalFramesJComboBox, "jm_setSelectedIndex_1", 1)
        JR.send(this$totalFramesJComboBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_totalFramesJComboBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel2, "jm_setText_1", "Column Total :")
        JR.send(this$totalAnimationsJComboBox, "jm_setSelectedIndex_1", 3)
        JR.send(this$totalAnimationsJComboBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_totalAnimationsJComboBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel3, "jm_setText_1", "Type:")
        JR.send(this$spriteTypeJComboBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_spriteTypeJComboBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        jPanel2Layout <- GroupLayout.jnew_1(this$jPanel2)
        JR.send(this$jPanel2, "jm_setLayout_1", jPanel2Layout)
        JR.send(jPanel2Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$jLabel1), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$totalFramesJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), 48, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel2), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$totalAnimationsJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), 39, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel3), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$spriteTypeJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), 172, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addContainerGap_2", GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())))
        JR.send(jPanel2Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel2Layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_2", GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_4", this$totalFramesJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel2), "jm_addComponent_4", this$totalAnimationsJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel3), "jm_addComponent_4", this$spriteTypeJComboBox, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))))
        JR.send(this$jLabel7, "jm_setText_1", "More Width:")
        JR.send(this$increaseWidthTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$increaseWidthTextField, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("SpriteSplitterImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_increaseWidthTextFieldActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel8, "jm_setText_1", "More Height:")
        JR.send(this$increaseHeightTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$jPanel2, GroupLayout.jstatic_PREFERRED_SIZE(), 415, Short.jstatic_MAX_VALUE()), "jm_addGap_3", 78, 78, 78)), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$writeOverOriginalJCheckBox), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$generateJButton)), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel5), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$widthReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel6), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$heightReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 46, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel7), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$increaseWidthTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel8), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$increaseHeightTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 46, GroupLayout.jstatic_PREFERRED_SIZE()))), "jm_addGap_3", 0, 0, Short.jstatic_MAX_VALUE()))), "jm_addContainerGap_0")))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$jPanel2, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel7), "jm_addComponent_4", this$increaseWidthTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 22, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel8), "jm_addComponent_4", this$increaseHeightTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel5), "jm_addComponent_4", this$widthReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 22, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel6), "jm_addComponent_4", this$heightReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()))), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$writeOverOriginalJCheckBox), "jm_addComponent_1", this$generateJButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_initComponents_0", SpriteSplitterImageJPanel.jvm_initComponents_0)

SpriteSplitterImageJPanel.jvm_writeOverOriginalJCheckBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_writeOverOriginalJCheckBoxActionPerformed_1", SpriteSplitterImageJPanel.jvm_writeOverOriginalJCheckBoxActionPerformed_1)

SpriteSplitterImageJPanel.jvm_generateJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_process_0")
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_generateJButtonActionPerformed_1", SpriteSplitterImageJPanel.jvm_generateJButtonActionPerformed_1)

SpriteSplitterImageJPanel.jvm_spriteTypeJComboBoxActionPerformed_1 <- function(this, evt) {
        spriteSplitterUtil <- SpriteSplitterUtil.jm_getInstance_0()
        JR.send(this$jLabel1, "jm_setText_1", JR.aget(JR.get(spriteSplitterUtil, "ANIMATIONS_LABELS"), JR.send(this$spriteTypeJComboBox, "jm_getSelectedIndex_0")))
        JR.send(this$jLabel2, "jm_setText_1", JR.aget(JR.get(spriteSplitterUtil, "ANIMATIONS_LABELS"), JR.i32(JR.send(this$spriteTypeJComboBox, "jm_getSelectedIndex_0") + 1)))
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_spriteTypeJComboBoxActionPerformed_1", SpriteSplitterImageJPanel.jvm_spriteTypeJComboBoxActionPerformed_1)

SpriteSplitterImageJPanel.jvm_totalAnimationsJComboBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_totalAnimationsJComboBoxActionPerformed_1", SpriteSplitterImageJPanel.jvm_totalAnimationsJComboBoxActionPerformed_1)

SpriteSplitterImageJPanel.jvm_totalFramesJComboBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_totalFramesJComboBoxActionPerformed_1", SpriteSplitterImageJPanel.jvm_totalFramesJComboBoxActionPerformed_1)

SpriteSplitterImageJPanel.jvm_widthReductionTextFieldActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_widthReductionTextFieldActionPerformed_1", SpriteSplitterImageJPanel.jvm_widthReductionTextFieldActionPerformed_1)

SpriteSplitterImageJPanel.jvm_increaseWidthTextFieldActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_increaseWidthTextFieldActionPerformed_1", SpriteSplitterImageJPanel.jvm_increaseWidthTextFieldActionPerformed_1)

SpriteSplitterImageJPanel.jvm_getImageProcessorInput_0 <- function(this) {
        return(this$imageProcessorInput)
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_getImageProcessorInput_0", SpriteSplitterImageJPanel.jvm_getImageProcessorInput_0)

SpriteSplitterImageJPanel.jvm_setImageProcessorInput_1 <- function(this, imageProcessorInput) {
        this$imageProcessorInput <- imageProcessorInput
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_setImageProcessorInput_1", SpriteSplitterImageJPanel.jvm_setImageProcessorInput_1)

SpriteSplitterImageJPanel.jvm_visit_3 <- function(this, generatedBufferedImage, name, index) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "VISIT"), this, JR.get(this$commonStrings, "VISIT"))
        this$result <- generatedBufferedImage
        JR.send(JR.send(this, "jm_getParent_0"), "jm_repaint_0")
        file <- JR.aget(JR.send(this$imageProcessorInput, "jm_getFiles_0"), index)
        if (!JR.send(this$writeOverOriginalJCheckBox, "jm_isSelected_0")) {
            filePath <- JR.send(file, "jm_getAbsolutePath_0")
            extensionIndex <- JR.indexOf(filePath, JR.get(this$imageStrings, "PNG_EXTENSION"))
            filePath <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.substring(filePath, 0, extensionIndex)), "jm_append_1", JR.get(this$commonSeps, "UNDERSCORE")), "jm_append_1", name), "jm_append_1", JR.get(this$imageStrings, "PNG_EXTENSION")))
            file <- File.jnew_1(filePath)
        }
        isWritten <- ImageIO.jm_write_3(this$result, JR.get(this$imageStrings, "PNG"), file)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "File: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", file)), "jm_append_1", " Wrote: "), "jm_appendboolean_1", isWritten)), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(SpriteSplitterImageJPanel.jclass, "jm_visit_3", SpriteSplitterImageJPanel.jvm_visit_3)



