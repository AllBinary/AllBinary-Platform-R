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

MirrorSpriteImageJPanel.jclass <- JR.newClass("MirrorSpriteImageJPanel", function() JPanel.jclass, function() list(ImageProcessorInputCompositeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, imageStrings = NULL, imageProcessorInput = NULL, result = NULL, generateJButton = NULL, horizontalJCheckBox = NULL, imageHeightIsFrameSizeJCheckBox = NULL, jLabel2 = NULL, jLayeredPane1 = NULL, jPanel1 = NULL, jPanel2 = NULL, jPanel3 = NULL, verticleJCheckBox = NULL, writeOverOriginalJCheckBox = NULL), FALSE)
MirrorSpriteImageJPanel.jclinitDone <- FALSE
MirrorSpriteImageJPanel.jclinit <- function() {
    if (!MirrorSpriteImageJPanel.jclinitDone) {
        MirrorSpriteImageJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MirrorSpriteImageJPanel.jfields <- function(this) {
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
    invisible(NULL)
}

MirrorSpriteImageJPanel.jinit_1 <- function(this, imageProcessorInput) {
        JPanel.jinit_0(this)
        MirrorSpriteImageJPanel.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", "Starting", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_initComponents_0")
        this$imageProcessorInput <- imageProcessorInput
    invisible(this)
}
MirrorSpriteImageJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(MirrorSpriteImageJPanel.jclass); MirrorSpriteImageJPanel.jinit_1(this, jp1); this }

MirrorSpriteImageJPanel.jvm_process_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("MirrorSpriteImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    generatedBufferedImageArray <- NULL
                    imageProcessorInput <- JR.send(this, "jm_getImageProcessorInput_0")
                    bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
                    {
                        index <- 0
                        while (index < JR.alength(bufferedImageArray)) {
                        generatedBufferedImageArray <- JR.send(MirrorImageUtil.jm_getInstance_0(), "jm_getImages_3", JR.aget(bufferedImageArray, index), JR.send(JR.get(this$.jouter, "verticleJCheckBox"), "jm_isSelected_0"), JR.send(JR.get(this$.jouter, "horizontalJCheckBox"), "jm_isSelected_0"))
                        JR.set(this$.jouter, "result", JR.send(BufferedImageUtil2.jm_getInstance_0(), "jm_createSpriteImage_1", generatedBufferedImageArray))
                        JR.send(JR.send(this, "jm_getParent_0"), "jm_repaint_0")
                        file <- JR.aget(JR.send(imageProcessorInput, "jm_getFiles_0"), index)
                        if (!JR.send(JR.get(this$.jouter, "writeOverOriginalJCheckBox"), "jm_isSelected_0")) {
                            filePath <- JR.send(file, "jm_getAbsolutePath_0")
                            extensionIndex <- JR.indexOf(filePath, JR.get(JR.get(this, "imageStrings"), "PNG_EXTENSION"))
                            filePath <- JR.concat(JR.str(JR.concat(JR.str(JR.substring(filePath, 0, extensionIndex)), "_mirror")), JR.str(JR.get(JR.get(this, "imageStrings"), "PNG_EXTENSION")))
                            JR.send(logUtil, "jm_putF_3", JR.concat("Renamed File: ", JR.str(filePath)), this, JR.get(JR.get(this, "commonStrings"), "RUN"))
                            file <- File.jnew_1(filePath)
                        }
                        isWritten <- ImageIO.jm_write_3(JR.get(this$.jouter, "result"), JR.get(JR.get(this, "imageStrings"), "PNG"), file)
                        JR.send(logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("File: ", JR.str(file))), " Wrote: ")), JR.boolean(isWritten)), this, JR.get(JR.get(this, "commonStrings"), "RUN"))
                            index <- JR.i32(index + 1)
                        }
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
JR.defineMethod(MirrorSpriteImageJPanel.jclass, "jm_process_0", MirrorSpriteImageJPanel.jvm_process_0)

MirrorSpriteImageJPanel.jvm_initComponents_0 <- function(this) {
        this$jLayeredPane1 <- JLayeredPane.jnew_0()
        this$jPanel1 <- local({
            jaclass <- JR.newClass("MirrorSpriteImageJPanel$Anonymous", function() JPanel.jclass, function() list(), list(), FALSE)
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
        this$imageHeightIsFrameSizeJCheckBox <- JCheckBox.jnew_0()
        this$horizontalJCheckBox <- JCheckBox.jnew_0()
        this$verticleJCheckBox <- JCheckBox.jnew_0()
        this$writeOverOriginalJCheckBox <- JCheckBox.jnew_0()
        this$generateJButton <- JButton.jnew_0()
        this$jPanel3 <- JPanel.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        jPanel1Layout <- GroupLayout.jnew_1(this$jPanel1)
        JR.send(this$jPanel1, "jm_setLayout_1", jPanel1Layout)
        JR.send(jPanel1Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_3", 0, 507, Short.jstatic_MAX_VALUE()))
        JR.send(jPanel1Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_3", 0, 230, Short.jstatic_MAX_VALUE()))
        JR.send(this$imageHeightIsFrameSizeJCheckBox, "jm_setSelected_1", TRUE)
        JR.send(this$imageHeightIsFrameSizeJCheckBox, "jm_setText_1", "Image Height Is Frame Size")
        JR.send(this$imageHeightIsFrameSizeJCheckBox, "jm_setEnabled_1", FALSE)
        JR.send(this$imageHeightIsFrameSizeJCheckBox, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MirrorSpriteImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_imageHeightIsFrameSizeJCheckBoxActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$horizontalJCheckBox, "jm_setSelected_1", TRUE)
        JR.send(this$horizontalJCheckBox, "jm_setText_1", "Horizontal")
        JR.send(this$horizontalJCheckBox, "jm_setEnabled_1", FALSE)
        JR.send(this$verticleJCheckBox, "jm_setText_1", "Verticle")
        JR.send(this$verticleJCheckBox, "jm_setEnabled_1", FALSE)
        JR.send(this$writeOverOriginalJCheckBox, "jm_setText_1", "Write Over Original")
        JR.send(this$generateJButton, "jm_setText_1", "Generate")
        JR.send(this$generateJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MirrorSpriteImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        jPanel2Layout <- GroupLayout.jnew_1(this$jPanel2)
        JR.send(this$jPanel2, "jm_setLayout_1", jPanel2Layout)
        JR.send(jPanel2Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()), "jm_add_1", this$verticleJCheckBox), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "UNRELATED")), "jm_add_1", this$horizontalJCheckBox), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", this$imageHeightIsFrameSizeJCheckBox), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", this$writeOverOriginalJCheckBox), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", this$generateJButton)))
        JR.send(jPanel2Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(jPanel2Layout, "jm_createSequentialGroup_0"), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel2Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "BASELINE")), "jm_add_4", this$imageHeightIsFrameSizeJCheckBox, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()), "jm_add_1", this$horizontalJCheckBox), "jm_add_1", this$verticleJCheckBox), "jm_add_1", this$writeOverOriginalJCheckBox), "jm_add_4", this$generateJButton, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), 25, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"))), "jm_addContainerGap_0")))
        JR.send(this$jLabel2, "jm_setText_1", "Results:")
        jPanel3Layout <- GroupLayout.jnew_1(this$jPanel3)
        JR.send(this$jPanel3, "jm_setLayout_1", jPanel3Layout)
        JR.send(jPanel3Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel3Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(jPanel3Layout, "jm_createSequentialGroup_0"), "jm_add_1", this$jLabel2), "jm_addContainerGap_2", 448, Short.jstatic_MAX_VALUE())))
        JR.send(jPanel3Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel3Layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", this$jLabel2))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING"), JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_add_4", this$jPanel3, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()), "jm_addContainerGap_0")), "jm_add_4", this$jPanel1, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()), "jm_add_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_add_4", this$jPanel2, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addContainerGap_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE())))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_add_4", this$jPanel2, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), 25, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_4", this$jPanel3, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_4", this$jPanel1, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(MirrorSpriteImageJPanel.jclass, "jm_initComponents_0", MirrorSpriteImageJPanel.jvm_initComponents_0)

MirrorSpriteImageJPanel.jvm_generateJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_process_0")
}
JR.defineMethod(MirrorSpriteImageJPanel.jclass, "jm_generateJButtonActionPerformed_1", MirrorSpriteImageJPanel.jvm_generateJButtonActionPerformed_1)

MirrorSpriteImageJPanel.jvm_imageHeightIsFrameSizeJCheckBoxActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(MirrorSpriteImageJPanel.jclass, "jm_imageHeightIsFrameSizeJCheckBoxActionPerformed_1", MirrorSpriteImageJPanel.jvm_imageHeightIsFrameSizeJCheckBoxActionPerformed_1)

MirrorSpriteImageJPanel.jvm_getImageProcessorInput_0 <- function(this) {
        return(this$imageProcessorInput)
}
JR.defineMethod(MirrorSpriteImageJPanel.jclass, "jm_getImageProcessorInput_0", MirrorSpriteImageJPanel.jvm_getImageProcessorInput_0)

MirrorSpriteImageJPanel.jvm_setImageProcessorInput_1 <- function(this, imageProcessorInput) {
        this$imageProcessorInput <- imageProcessorInput
}
JR.defineMethod(MirrorSpriteImageJPanel.jclass, "jm_setImageProcessorInput_1", MirrorSpriteImageJPanel.jvm_setImageProcessorInput_1)



