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
# package org.allbinary.image.gui

RotationImageJPanel.jclass <- JR.newClass("RotationImageJPanel", function() JPanel.jclass, function() list(ImageProcessedVisitor.jclass),
    list(logUtil = NULL, commonStrings = NULL, imageStrings = NULL, imageProcessorInput = NULL, result = NULL, generateJButton = NULL, jLabel1 = NULL, jLabel2 = NULL, jLabel3 = NULL, jPanel1 = NULL, jPanel2 = NULL, jPanel3 = NULL, totalAngleJComboBox = NULL, writeOverOriginalJCheckBox = NULL), FALSE)
RotationImageJPanel.jclinitDone <- FALSE
RotationImageJPanel.jclinit <- function() {
    if (!RotationImageJPanel.jclinitDone) {
        RotationImageJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RotationImageJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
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
}

RotationImageJPanel.jinit_1 <- function(this, imageProcessorInput) {
        JPanel.jinit_0(this)
        RotationImageJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        this$imageProcessorInput <- imageProcessorInput
    invisible(this)
}
RotationImageJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(RotationImageJPanel.jclass); RotationImageJPanel.jinit_1(this, jp1); this }

RotationImageJPanel.jvm_process_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("RotationImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    angleAsString <- JR.send(JR.get(this$.jouter, "totalAngleJComboBox"), "jm_getSelectedItem_0")
                    JR.send(ImageArrayRotationUtil.jm_getInstance_0(), "jm_process_3", JR.send(this, "jm_getImageProcessorInput_0"), angleAsString, this$.jouter)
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
JR.defineMethod(RotationImageJPanel.jclass, "jm_process_0", RotationImageJPanel.jvm_process_0)

RotationImageJPanel.jvm_initComponents_0 <- function(this) {
        this$jPanel1 <- local({
            jaclass <- JR.newClass("RotationImageJPanel$Anonymous", function() JPanel.jclass, function() list(), list(), FALSE)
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
        this$jPanel2 <- JPanel.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        this$generateJButton <- JButton.jnew_0()
        this$totalAngleJComboBox <- JComboBox.jnew_0()
        this$jLabel3 <- JLabel.jnew_0()
        this$writeOverOriginalJCheckBox <- JCheckBox.jnew_0()
        this$jPanel3 <- JPanel.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        jPanel1Layout <- GroupLayout.jnew_1(this$jPanel1)
        JR.send(this$jPanel1, "jm_setLayout_1", jPanel1Layout)
        JR.send(jPanel1Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_3", 0, 436, Short.jstatic_MAX_VALUE()))
        JR.send(jPanel1Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_3", 0, 227, Short.jstatic_MAX_VALUE()))
        JR.send(this$generateJButton, "jm_setText_1", "Generate")
        JR.send(this$generateJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("RotationImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$totalAngleJComboBox, "jm_setModel_1", DefaultComboBoxModel.jnew_1(JR.arrayOf(list(), JR.get(this$commonStrings, "UP"), JR.get(this$commonStrings, "DOWN"), "-90", "90")))
        JR.send(this$totalAngleJComboBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("RotationImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_totalAngleJComboBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel3, "jm_setText_1", "Total Angle:")
        JR.send(this$writeOverOriginalJCheckBox, "jm_setText_1", "Write Over Original")
        jPanel2Layout <- GroupLayout.jnew_1(this$jPanel2)
        JR.send(this$jPanel2, "jm_setLayout_1", jPanel2Layout)
        JR.send(jPanel2Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createSequentialGroup_0"), "jm_add_3", 8, 8, 8), "jm_add_1", this$jLabel1), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", this$jLabel3), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_4", this$totalAngleJComboBox, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", this$writeOverOriginalJCheckBox), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", this$generateJButton), "jm_addContainerGap_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE())))
        JR.send(jPanel2Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "BASELINE")), "jm_add_1", this$jLabel1), "jm_add_1", this$generateJButton), "jm_add_4", this$totalAngleJComboBox, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_add_1", this$jLabel3), "jm_add_1", this$writeOverOriginalJCheckBox)))
        JR.send(this$jLabel2, "jm_setText_1", "Results:")
        jPanel3Layout <- GroupLayout.jnew_1(this$jPanel3)
        JR.send(this$jPanel3, "jm_setLayout_1", jPanel3Layout)
        JR.send(jPanel3Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel3Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(jPanel3Layout, "jm_createSequentialGroup_0"), "jm_add_1", this$jLabel2), "jm_addContainerGap_2", 377, Short.jstatic_MAX_VALUE())))
        JR.send(jPanel3Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel3Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", this$jLabel2))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_5", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING"), this$jPanel2, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()), "jm_add_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_add_4", this$jPanel3, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()), "jm_addContainerGap_0")), "jm_add_4", this$jPanel1, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_add_4", this$jPanel2, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "UNRELATED")), "jm_add_4", this$jPanel3, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_4", this$jPanel1, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(RotationImageJPanel.jclass, "jm_initComponents_0", RotationImageJPanel.jvm_initComponents_0)

RotationImageJPanel.jvm_generateJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_process_0")
}
JR.defineMethod(RotationImageJPanel.jclass, "jm_generateJButtonActionPerformed_1", RotationImageJPanel.jvm_generateJButtonActionPerformed_1)

RotationImageJPanel.jvm_totalAngleJComboBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(RotationImageJPanel.jclass, "jm_totalAngleJComboBoxActionPerformed_1", RotationImageJPanel.jvm_totalAngleJComboBoxActionPerformed_1)

RotationImageJPanel.jvm_getImageProcessorInput_0 <- function(this) {
        return(this$imageProcessorInput)
}
JR.defineMethod(RotationImageJPanel.jclass, "jm_getImageProcessorInput_0", RotationImageJPanel.jvm_getImageProcessorInput_0)

RotationImageJPanel.jvm_setImageProcessorInput_1 <- function(this, imageProcessorInput) {
        this$imageProcessorInput <- imageProcessorInput
}
JR.defineMethod(RotationImageJPanel.jclass, "jm_setImageProcessorInput_1", RotationImageJPanel.jvm_setImageProcessorInput_1)

RotationImageJPanel.jvm_visit_3 <- function(this, generatedBufferedImage, name, index) {
        this$result <- generatedBufferedImage
        JR.send(JR.send(this, "jm_getParent_0"), "jm_repaint_0")
        file <- JR.aget(JR.send(this$imageProcessorInput, "jm_getFiles_0"), index)
        if (!JR.send(this$writeOverOriginalJCheckBox, "jm_isSelected_0")) {
            filePath <- JR.send(file, "jm_getAbsolutePath_0")
            extensionIndex <- JR.indexOf(filePath, JR.get(this$imageStrings, "PNG_EXTENSION"))
            filePath <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.substring(filePath, 0, extensionIndex)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "UNDERSCORE")), "jm_append_1", name), "jm_append_1", JR.get(this$imageStrings, "PNG_EXTENSION")))
            file <- File.jnew_1(filePath)
        }
        isWritten <- ImageIO.jm_write_3(this$result, JR.get(this$imageStrings, "PNG"), file)
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("File: ", JR.str(file))), " Wrote: ")), JR.boolean(isWritten)), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(RotationImageJPanel.jclass, "jm_visit_3", RotationImageJPanel.jvm_visit_3)



