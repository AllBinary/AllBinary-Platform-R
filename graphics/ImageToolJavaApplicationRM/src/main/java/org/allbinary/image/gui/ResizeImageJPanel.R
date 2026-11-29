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

ResizeImageJPanel.jclass <- JR.newClass("ResizeImageJPanel", function() JPanel.jclass, function() list(ImageProcessorInputCompositeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, imageProcessorInput = NULL, aboveJButton = NULL, adjustFor16AboveJButton = NULL, adjustFor16BelowJButton = NULL, floatPercentJTextField = NULL, jComboBox1 = NULL, jLabel1 = NULL, jLabel2 = NULL, jLabel3 = NULL, jTextField1 = NULL, jTextField2 = NULL, updateJButton = NULL), FALSE)
ResizeImageJPanel.jclinitDone <- FALSE
ResizeImageJPanel.jclinit <- function() {
    if (!ResizeImageJPanel.jclinitDone) {
        ResizeImageJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ResizeImageJPanel.jfields <- function(this) {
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
}

ResizeImageJPanel.jinit_1 <- function(this, imageProcessorInput) {
        JPanel.jinit_0(this)
        ResizeImageJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        this$imageProcessorInput <- imageProcessorInput
        numberStringArray <- JR.newArray(NULL, 101)
        JR.aset(numberStringArray, 0, JR.str(JR.i32(-1)))
        {
            index <- 1
            while (index < 100) {
            JR.aset(numberStringArray, index, JR.str(index))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this$jComboBox1, "jm_setModel_1", DefaultComboBoxModel.jnew_1(numberStringArray))
        araster <- JR.send(JR.aget(JR.send(this$imageProcessorInput, "jm_getBufferedImageArray_0"), 0), "jm_getAlphaRaster_0")
        if (is.null(araster)) {
            JR.println("there is no Alpha channel!!!!!!!!!")
        } else {
            JR.println("Alpha channel found !")
        }
    invisible(this)
}
ResizeImageJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(ResizeImageJPanel.jclass); ResizeImageJPanel.jinit_1(this, jp1); this }

ResizeImageJPanel.jvm_process_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    imageUtil <- ImageUtil.jm_getInstance_0()
                    percent <- Integer.jm_valueOf_1(JR.send(JR.get(this$.jouter, "jComboBox1"), "jm_getSelectedItem_0"))
                    percentAsFloat <- Float.jm_parseFloat_1(JR.send(JR.get(this$.jouter, "floatPercentJTextField"), "jm_getText_0"))
                    imageProcessorInput <- JR.send(this, "jm_getImageProcessorInput_0")
                    files <- JR.send(imageProcessorInput, "jm_getFiles_0")
                    generatedBufferedImageArray <- NULL
                    if (JR.send(percentAsFloat, "jm_intValue_0") != JR.i32(-1)) {
                        generatedBufferedImageArray <- JR.send(imageUtil, "jm_createBufferedImage2_3", JR.send(imageProcessorInput, "jm_getBufferedImageArray_0"), percentAsFloat, TRUE)
                    } else if (JR.send(percent, "jm_intValue_0") != JR.i32(-1)) {
                        generatedBufferedImageArray <- JR.send(imageUtil, "jm_createBufferedImageForResize_3", JR.send(imageProcessorInput, "jm_getBufferedImageArray_0"), percent, TRUE)
                    } else {
                        width <- Integer.jm_valueOf_1(JR.send(JR.get(this$.jouter, "jTextField1"), "jm_getText_0"))
                        height <- Integer.jm_valueOf_1(JR.send(JR.get(this$.jouter, "jTextField2"), "jm_getText_0"))
                        generatedBufferedImageArray <- JR.send(imageUtil, "jm_createBufferedImage3_4", JR.send(imageProcessorInput, "jm_getBufferedImageArray_0"), width, height, TRUE)
                    }
                    araster <- JR.send(JR.aget(generatedBufferedImageArray, 0), "jm_getAlphaRaster_0")
                    if (is.null(araster)) {
                        JR.println("No Alpha Channel In Result")
                    } else {
                        JR.println("Found Alpha Channel In Result")
                    }
                    imagePersistanceUtil <- ImagePersistanceUtil.jm_getInstance_0()
                    {
                        index <- 0
                        while (index < JR.alength(generatedBufferedImageArray)) {
                        JR.send(imagePersistanceUtil, "jm_saveWithBatik_2", FileWrapperUtil.jm_wrapFile_1(JR.aget(files, index)), JR.aget(generatedBufferedImageArray, index))
                            index <- JR.i32(index + 1)
                        }
                    }
                    JR.send(JR.send(this, "jm_getParent_0"), "jm_repaint_0")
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
JR.defineMethod(ResizeImageJPanel.jclass, "jm_process_0", ResizeImageJPanel.jvm_process_0)

ResizeImageJPanel.jvm_update_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    imageProcessorInput <- JR.send(this, "jm_getImageProcessorInput_0")
                    size <- JR.alength(JR.send(imageProcessorInput, "jm_getBufferedImageArray_0"))
                    bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
                    bufferedImage <- NULL
                    {
                        index <- 0
                        while (index < size) {
                        bufferedImage <- JR.aget(bufferedImageArray, 0)
                        JR.send(JR.get(this$.jouter, "jTextField1"), "jm_setText_1", JR.str(JR.send(bufferedImage, "jm_getWidth_0")))
                        JR.send(JR.get(this$.jouter, "jTextField2"), "jm_setText_1", JR.str(JR.send(bufferedImage, "jm_getHeight_0")))
                            index <- JR.i32(index + 1)
                        }
                    }
                    JR.send(JR.send(this, "jm_getParent_0"), "jm_repaint_0")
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
JR.defineMethod(ResizeImageJPanel.jclass, "jm_update_0", ResizeImageJPanel.jvm_update_0)

ResizeImageJPanel.jvm_updateFor16Above_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    imageProcessorInput <- JR.send(this, "jm_getImageProcessorInput_0")
                    size <- JR.alength(JR.send(imageProcessorInput, "jm_getBufferedImageArray_0"))
                    bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
                    bufferedImage <- NULL
                    {
                        index <- 0
                        while (index < size) {
                        bufferedImage <- JR.aget(bufferedImageArray, 0)
                        JR.send(JR.get(this$.jouter, "jTextField1"), "jm_setText_1", JR.str(JR.imul(JR.idiv(JR.send(bufferedImage, "jm_getWidth_0"), 16), 16)))
                        JR.send(JR.get(this$.jouter, "jTextField2"), "jm_setText_1", JR.str(JR.imul(JR.idiv(JR.send(bufferedImage, "jm_getHeight_0"), 16), 16)))
                            index <- JR.i32(index + 1)
                        }
                    }
                    JR.send(JR.send(this, "jm_getParent_0"), "jm_repaint_0")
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
JR.defineMethod(ResizeImageJPanel.jclass, "jm_updateFor16Above_0", ResizeImageJPanel.jvm_updateFor16Above_0)

ResizeImageJPanel.jvm_updateFor16Below_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    imageProcessorInput <- JR.send(this, "jm_getImageProcessorInput_0")
                    size <- JR.alength(JR.send(imageProcessorInput, "jm_getBufferedImageArray_0"))
                    bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
                    bufferedImage <- NULL
                    {
                        index <- 0
                        while (index < size) {
                        bufferedImage <- JR.aget(bufferedImageArray, 0)
                        JR.send(JR.get(this$.jouter, "jTextField1"), "jm_setText_1", JR.str(JR.imul((JR.i32((JR.idiv(JR.send(bufferedImage, "jm_getWidth_0"), 16)) + 1)), 16)))
                        JR.send(JR.get(this$.jouter, "jTextField2"), "jm_setText_1", JR.str(JR.imul((JR.i32((JR.idiv(JR.send(bufferedImage, "jm_getHeight_0"), 16)) + 1)), 16)))
                            index <- JR.i32(index + 1)
                        }
                    }
                    JR.send(JR.send(this, "jm_getParent_0"), "jm_repaint_0")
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
JR.defineMethod(ResizeImageJPanel.jclass, "jm_updateFor16Below_0", ResizeImageJPanel.jvm_updateFor16Below_0)

ResizeImageJPanel.jvm_getImageProcessorInput_0 <- function(this) {
        return(this$imageProcessorInput)
}
JR.defineMethod(ResizeImageJPanel.jclass, "jm_getImageProcessorInput_0", ResizeImageJPanel.jvm_getImageProcessorInput_0)

ResizeImageJPanel.jvm_setImageProcessorInput_1 <- function(this, imageProcessorInput) {
        this$imageProcessorInput <- imageProcessorInput
}
JR.defineMethod(ResizeImageJPanel.jclass, "jm_setImageProcessorInput_1", ResizeImageJPanel.jvm_setImageProcessorInput_1)

ResizeImageJPanel.jvm_initComponents_0 <- function(this) {
        this$jLabel1 <- JLabel.jnew_0()
        this$jComboBox1 <- JComboBox.jnew_0()
        this$aboveJButton <- JButton.jnew_0()
        this$jTextField1 <- JTextField.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$jLabel3 <- JLabel.jnew_0()
        this$jTextField2 <- JTextField.jnew_0()
        this$updateJButton <- JButton.jnew_0()
        this$floatPercentJTextField <- JTextField.jnew_0()
        this$adjustFor16AboveJButton <- JButton.jnew_0()
        this$adjustFor16BelowJButton <- JButton.jnew_0()
        JR.send(this$jLabel1, "jm_setText_1", "Percent:")
        JR.send(this$jComboBox1, "jm_setModel_1", DefaultComboBoxModel.jnew_1(JR.arrayOf(list(), "Item 1", "Item 2", "Item 3", "Item 4")))
        JR.send(this$aboveJButton, "jm_setText_1", "Process")
        JR.send(this$aboveJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_aboveJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel2, "jm_setText_1", "Width:")
        JR.send(this$jLabel3, "jm_setText_1", "Height:")
        JR.send(this$updateJButton, "jm_setText_1", "Update")
        JR.send(this$updateJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_updateJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$floatPercentJTextField, "jm_setText_1", "-1.000000")
        JR.send(this$floatPercentJTextField, "jm_setMinimumSize_1", Dimension.jnew_2(120, 22))
        JR.send(this$adjustFor16AboveJButton, "jm_setText_1", "Adjust for 16 Above")
        JR.send(this$adjustFor16AboveJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_adjustFor16AboveJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$adjustFor16BelowJButton, "jm_setText_1", "Adjust for 16 Below")
        JR.send(this$adjustFor16BelowJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ResizeImageJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_adjustFor16BelowJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$jLabel2), "jm_addComponent_1", this$jLabel3)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), FALSE), "jm_addComponent_4", this$jComboBox1, 0, GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$jTextField1), "jm_addComponent_1", this$jTextField2)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "UNRELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$floatPercentJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$adjustFor16AboveJButton), "jm_addComponent_1", this$adjustFor16BelowJButton)), "jm_addContainerGap_2", GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE())), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$updateJButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$aboveJButton), "jm_addGap_3", 0, 250, Short.jstatic_MAX_VALUE())))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_4", this$jComboBox1, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_4", this$floatPercentJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_4", this$jTextField1, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel2), "jm_addComponent_1", this$adjustFor16AboveJButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel3), "jm_addComponent_4", this$jTextField2, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$adjustFor16BelowJButton)), "jm_addGap_3", 18, 18, 18), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$aboveJButton), "jm_addComponent_1", this$updateJButton)), "jm_addContainerGap_2", 175, Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(ResizeImageJPanel.jclass, "jm_initComponents_0", ResizeImageJPanel.jvm_initComponents_0)

ResizeImageJPanel.jvm_aboveJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_process_0")
}
JR.defineMethod(ResizeImageJPanel.jclass, "jm_aboveJButtonActionPerformed_1", ResizeImageJPanel.jvm_aboveJButtonActionPerformed_1)

ResizeImageJPanel.jvm_updateJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_update_0")
}
JR.defineMethod(ResizeImageJPanel.jclass, "jm_updateJButtonActionPerformed_1", ResizeImageJPanel.jvm_updateJButtonActionPerformed_1)

ResizeImageJPanel.jvm_adjustFor16AboveJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateFor16Above_0")
}
JR.defineMethod(ResizeImageJPanel.jclass, "jm_adjustFor16AboveJButtonActionPerformed_1", ResizeImageJPanel.jvm_adjustFor16AboveJButtonActionPerformed_1)

ResizeImageJPanel.jvm_adjustFor16BelowJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateFor16Below_0")
}
JR.defineMethod(ResizeImageJPanel.jclass, "jm_adjustFor16BelowJButtonActionPerformed_1", ResizeImageJPanel.jvm_adjustFor16BelowJButtonActionPerformed_1)



