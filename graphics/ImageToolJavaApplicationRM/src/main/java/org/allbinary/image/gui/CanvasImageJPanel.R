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

CanvasImageJPanel.jclass <- JR.newClass("CanvasImageJPanel", function() JPanel.jclass, function() list(ImageProcessedVisitor.jclass),
    list(logUtil = NULL, commonStrings = NULL, commonSeps = NULL, imageStrings = NULL, imageProcessorInput = NULL, result = NULL, generateJButton = NULL, heightReductionTextField = NULL, heightReductionTextField1 = NULL, jLabel4 = NULL, jLabel5 = NULL, jLabel6 = NULL, jLabel7 = NULL, jLabel8 = NULL, jPanel1 = NULL, jPanel2 = NULL, widthReductionTextField = NULL, widthReductionTextField1 = NULL, writeOverOriginalJCheckBox = NULL), FALSE)
CanvasImageJPanel.jclinitDone <- FALSE
CanvasImageJPanel.jclinit <- function() {
    if (!CanvasImageJPanel.jclinitDone) {
        CanvasImageJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CanvasImageJPanel.jfields <- function(this) {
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
}

CanvasImageJPanel.jinit_1 <- function(this, imageProcessorInput) {
        JPanel.jinit_0(this)
        CanvasImageJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        this$imageProcessorInput <- imageProcessorInput
    invisible(this)
}
CanvasImageJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(CanvasImageJPanel.jclass); CanvasImageJPanel.jinit_1(this, jp1); this }

CanvasImageJPanel.jvm_process_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("CanvasImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    canvasTrimUtil <- CanvasTrimUtil.jm_getInstance_0()
                    canvasExpandUtil <- CanvasExpandUtil.jm_getInstance_0()
                    leftReduction <- Integer.jm_valueOf_1(JR.send(JR.get(this, "widthReductionTextField1"), "jm_getText_0"))
                    topReduction <- Integer.jm_valueOf_1(JR.send(JR.get(this, "heightReductionTextField1"), "jm_getText_0"))
                    widthReduction <- Integer.jm_valueOf_1(JR.send(JR.get(this, "widthReductionTextField"), "jm_getText_0"))
                    heightReduction <- Integer.jm_valueOf_1(JR.send(JR.get(this, "heightReductionTextField"), "jm_getText_0"))
                    if (leftReduction <= 0 || topReduction <= 0 || widthReduction <= 0 || heightReduction <= 0) {
                        JR.send(canvasTrimUtil, "jm_process_6", JR.send(this, "jm_getImageProcessorInput_0"), JR.i32(-leftReduction), JR.i32(-topReduction), JR.i32(-widthReduction), JR.i32(-heightReduction), this$.jouter)
                    } else {
                        JR.send(canvasExpandUtil, "jm_process_4", JR.send(this, "jm_getImageProcessorInput_0"), leftReduction, topReduction, this$.jouter)
                    }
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
JR.defineMethod(CanvasImageJPanel.jclass, "jm_process_0", CanvasImageJPanel.jvm_process_0)

CanvasImageJPanel.jvm_initComponents_0 <- function(this) {
        this$writeOverOriginalJCheckBox <- JCheckBox.jnew_0()
        this$jPanel1 <- local({
            jaclass <- JR.newClass("CanvasImageJPanel$Anonymous", function() JPanel.jclass, function() list(), list(), FALSE)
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
        this$generateJButton <- JButton.jnew_0()
        this$jLabel4 <- JLabel.jnew_0()
        this$jPanel2 <- JPanel.jnew_0()
        this$jLabel5 <- JLabel.jnew_0()
        this$widthReductionTextField <- JTextField.jnew_0()
        this$jLabel6 <- JLabel.jnew_0()
        this$heightReductionTextField <- JTextField.jnew_0()
        this$widthReductionTextField1 <- JTextField.jnew_0()
        this$jLabel7 <- JLabel.jnew_0()
        this$jLabel8 <- JLabel.jnew_0()
        this$heightReductionTextField1 <- JTextField.jnew_0()
        JR.send(this$writeOverOriginalJCheckBox, "jm_setSelected_1", TRUE)
        JR.send(this$writeOverOriginalJCheckBox, "jm_setText_1", "Write Over Original")
        JR.send(this$writeOverOriginalJCheckBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("CanvasImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_writeOverOriginalJCheckBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        jPanel1Layout <- GroupLayout.jnew_1(this$jPanel1)
        JR.send(this$jPanel1, "jm_setLayout_1", jPanel1Layout)
        JR.send(jPanel1Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 0, Short.jstatic_MAX_VALUE()))
        JR.send(jPanel1Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 196, Short.jstatic_MAX_VALUE()))
        JR.send(this$generateJButton, "jm_setText_1", "Generate")
        JR.send(this$generateJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("CanvasImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel4, "jm_setText_1", "Results:")
        JR.send(this$jLabel5, "jm_setText_1", "Right:")
        JR.send(this$widthReductionTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$widthReductionTextField, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("CanvasImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_widthReductionTextFieldActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel6, "jm_setText_1", "Bottom")
        JR.send(this$heightReductionTextField, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$widthReductionTextField1, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this$widthReductionTextField1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("CanvasImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_widthReductionTextField1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel7, "jm_setText_1", "Top")
        JR.send(this$jLabel8, "jm_setText_1", "Left:")
        JR.send(this$heightReductionTextField1, "jm_setText_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        jPanel2Layout <- GroupLayout.jnew_1(this$jPanel2)
        JR.send(this$jPanel2, "jm_setLayout_1", jPanel2Layout)
        JR.send(jPanel2Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$jLabel8), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$widthReductionTextField1, GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel5), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$widthReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 41, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel7), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$heightReductionTextField1, GroupLayout.jstatic_PREFERRED_SIZE(), 46, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel6), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$heightReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 46, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addContainerGap_2", 140, Short.jstatic_MAX_VALUE())))
        JR.send(jPanel2Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(jPanel2Layout, "jm_createSequentialGroup_0"), "jm_addGap_3", 0, 16, Short.jstatic_MAX_VALUE()), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel6), "jm_addComponent_4", this$heightReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel8), "jm_addComponent_4", this$widthReductionTextField1, GroupLayout.jstatic_PREFERRED_SIZE(), 22, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel7), "jm_addComponent_4", this$heightReductionTextField1, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel5), "jm_addComponent_4", this$widthReductionTextField, GroupLayout.jstatic_PREFERRED_SIZE(), 22, GroupLayout.jstatic_PREFERRED_SIZE())))))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$jPanel2, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addGap_3", 78, 78, 78)), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$jLabel4), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$writeOverOriginalJCheckBox), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$generateJButton))), "jm_addGap_3", 0, 0, Short.jstatic_MAX_VALUE()))), "jm_addContainerGap_0")))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$jPanel2, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$generateJButton), "jm_addComponent_1", this$writeOverOriginalJCheckBox)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel4), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(CanvasImageJPanel.jclass, "jm_initComponents_0", CanvasImageJPanel.jvm_initComponents_0)

CanvasImageJPanel.jvm_writeOverOriginalJCheckBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(CanvasImageJPanel.jclass, "jm_writeOverOriginalJCheckBoxActionPerformed_1", CanvasImageJPanel.jvm_writeOverOriginalJCheckBoxActionPerformed_1)

CanvasImageJPanel.jvm_generateJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_process_0")
}
JR.defineMethod(CanvasImageJPanel.jclass, "jm_generateJButtonActionPerformed_1", CanvasImageJPanel.jvm_generateJButtonActionPerformed_1)

CanvasImageJPanel.jvm_widthReductionTextFieldActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(CanvasImageJPanel.jclass, "jm_widthReductionTextFieldActionPerformed_1", CanvasImageJPanel.jvm_widthReductionTextFieldActionPerformed_1)

CanvasImageJPanel.jvm_widthReductionTextField1ActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(CanvasImageJPanel.jclass, "jm_widthReductionTextField1ActionPerformed_1", CanvasImageJPanel.jvm_widthReductionTextField1ActionPerformed_1)

CanvasImageJPanel.jvm_getImageProcessorInput_0 <- function(this) {
        return(this$imageProcessorInput)
}
JR.defineMethod(CanvasImageJPanel.jclass, "jm_getImageProcessorInput_0", CanvasImageJPanel.jvm_getImageProcessorInput_0)

CanvasImageJPanel.jvm_setImageProcessorInput_1 <- function(this, imageProcessorInput) {
        this$imageProcessorInput <- imageProcessorInput
}
JR.defineMethod(CanvasImageJPanel.jclass, "jm_setImageProcessorInput_1", CanvasImageJPanel.jvm_setImageProcessorInput_1)

CanvasImageJPanel.jvm_visit_3 <- function(this, generatedBufferedImage, name, index) {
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
JR.defineMethod(CanvasImageJPanel.jclass, "jm_visit_3", CanvasImageJPanel.jvm_visit_3)



