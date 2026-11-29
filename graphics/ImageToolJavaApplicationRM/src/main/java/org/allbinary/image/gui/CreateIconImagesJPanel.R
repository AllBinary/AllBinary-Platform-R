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

CreateIconImagesJPanel.jclass <- JR.newClass("CreateIconImagesJPanel", function() JPanel.jclass, function() list(ImageProcessorInputCompositeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, imageProcessorInput = NULL, aboveJButton = NULL), FALSE)
CreateIconImagesJPanel.jclinitDone <- FALSE
CreateIconImagesJPanel.jclinit <- function() {
    if (!CreateIconImagesJPanel.jclinitDone) {
        CreateIconImagesJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CreateIconImagesJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CreateIconImagesJPanel.jinit_1 <- function(this, imageProcessorInput) {
        JPanel.jinit_0(this)
        CreateIconImagesJPanel.jfields(this)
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
        araster <- JR.send(JR.aget(JR.send(this$imageProcessorInput, "jm_getBufferedImageArray_0"), 0), "jm_getAlphaRaster_0")
        if (is.null(araster)) {
            JR.println("there is no Alpha channel!!!!!!!!!")
        } else {
            JR.println("Alpha channel found !")
        }
    invisible(this)
}
CreateIconImagesJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(CreateIconImagesJPanel.jclass); CreateIconImagesJPanel.jinit_1(this, jp1); this }

CreateIconImagesJPanel.jvm_process_0 <- function(this) {
        JR.send(local({
            jaclass <- JR.newClass("CreateIconImagesJPanel$Anonymous", function() Thread.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    imageUtil <- ImageUtil.jm_getInstance_0()
                    stringMaker <- StringMaker.jnew_0()
                    imageProcessorInput <- JR.send(this, "jm_getImageProcessorInput_0")
                    files <- JR.send(imageProcessorInput, "jm_getFiles_0")
                    iconWidthList <- BasicArrayListD.jnew_0()
                    iconHeightList <- BasicArrayListD.jnew_0()
                    JR.send(iconWidthList, "jm_add_1", 864)
                    JR.send(iconHeightList, "jm_add_1", 864)
                    ANDROID <- "android-icon-"
                    IOS <- "ios-icon-"
                    size <- JR.send(iconWidthList, "jm_size_0")
                    width <- 0
                    height <- 0
                    {
                        index2 <- 0
                        while (index2 < size) {
                        width <- JR.send((JR.send(iconWidthList, "jm_get_1", index2)), "jm_intValue_0")
                        height <- JR.send((JR.send(iconHeightList, "jm_get_1", index2)), "jm_intValue_0")
                        generatedBufferedImageArray <- JR.send(imageUtil, "jm_createBufferedImage3_4", JR.send(imageProcessorInput, "jm_getBufferedImageArray_0"), width, height, TRUE)
                        imagePersistanceUtil <- ImagePersistanceUtil.jm_getInstance_0()
                        {
                            index <- 0
                            while (index < JR.alength(generatedBufferedImageArray)) {
                            filePath <- JR.send(JR.aget(files, index), "jm_getAbsolutePath_0")
                            endIndex <- JR.lastIndexOf(filePath, 92)
                            path <- JR.substring(filePath, 0, JR.i32(endIndex + 1))
                            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                            JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", path), "jm_append_1", ANDROID), "jm_appendint_1", width), "jm_append_1", JR.get(CanvasStrings.jm_getInstance_0(), "j_PNG"))
                            newFilePath <- JR.toString(stringMaker)
                            JR.send(imagePersistanceUtil, "jm_saveWithBatik_2", AbFile.jm_createAbFile_1(newFilePath), JR.aget(generatedBufferedImageArray, index))
                            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                            JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", path), "jm_append_1", IOS), "jm_appendint_1", width), "jm_append_1", JR.get(CanvasStrings.jm_getInstance_0(), "j_PNG"))
                            newFilePath <- JR.toString(stringMaker)
                            JR.send(imagePersistanceUtil, "jm_saveWithBatik_2", AbFile.jm_createAbFile_1(newFilePath), JR.aget(generatedBufferedImageArray, index))
                                index <- JR.i32(index + 1)
                            }
                        }
                            index2 <- JR.i32(index2 + 1)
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
JR.defineMethod(CreateIconImagesJPanel.jclass, "jm_process_0", CreateIconImagesJPanel.jvm_process_0)

CreateIconImagesJPanel.jvm_getImageProcessorInput_0 <- function(this) {
        return(this$imageProcessorInput)
}
JR.defineMethod(CreateIconImagesJPanel.jclass, "jm_getImageProcessorInput_0", CreateIconImagesJPanel.jvm_getImageProcessorInput_0)

CreateIconImagesJPanel.jvm_setImageProcessorInput_1 <- function(this, imageProcessorInput) {
        this$imageProcessorInput <- imageProcessorInput
}
JR.defineMethod(CreateIconImagesJPanel.jclass, "jm_setImageProcessorInput_1", CreateIconImagesJPanel.jvm_setImageProcessorInput_1)

CreateIconImagesJPanel.jvm_initComponents_0 <- function(this) {
        this$aboveJButton <- JButton.jnew_0()
        JR.send(this$aboveJButton, "jm_setText_1", "Process")
        JR.send(this$aboveJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("CreateIconImagesJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_aboveJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$aboveJButton), "jm_addGap_3", 0, 335, Short.jstatic_MAX_VALUE())))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$aboveJButton), "jm_addContainerGap_2", 286, Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(CreateIconImagesJPanel.jclass, "jm_initComponents_0", CreateIconImagesJPanel.jvm_initComponents_0)

CreateIconImagesJPanel.jvm_aboveJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_process_0")
}
JR.defineMethod(CreateIconImagesJPanel.jclass, "jm_aboveJButtonActionPerformed_1", CreateIconImagesJPanel.jvm_aboveJButtonActionPerformed_1)



