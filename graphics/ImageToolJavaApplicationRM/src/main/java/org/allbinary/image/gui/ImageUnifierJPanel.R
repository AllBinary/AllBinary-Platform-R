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

ImageUnifierJPanel.jclass <- JR.newClass("ImageUnifierJPanel", function() JPanel.jclass, function() list(ImageProcessorInputCompositeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, imageStrings = NULL, imagesRatioUtil = NULL, imageProcessorInput = NULL, icon = NULL, imageUnifierProperties = NULL, result = NULL, isImageFillIn = FALSE, avgRatioJTextField = NULL, cellHeightJTextField = NULL, cellRatioJTextField = NULL, cellWidthJTextField = NULL, columnsJTextField = NULL, downJButton = NULL, fudgeItJButton = NULL, imageJList = NULL, jButton1 = NULL, jButton2 = NULL, jButtonOrder = NULL, jLabel1 = NULL, jLabel2 = NULL, jLabel3 = NULL, jLabel4 = NULL, jLabel5 = NULL, jLabel6 = NULL, jPanel1 = NULL, jScrollPane1 = NULL, jScrollPane2 = NULL, rowsJTextField = NULL, upJButton = NULL), FALSE)
ImageUnifierJPanel.jclinitDone <- FALSE
ImageUnifierJPanel.jclinit <- function() {
    if (!ImageUnifierJPanel.jclinitDone) {
        ImageUnifierJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageUnifierJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$imageStrings <- ImageStrings.jm_getInstance_0()
    this$imagesRatioUtil <- ImagesRatioUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$isImageFillIn <- TRUE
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

ImageUnifierJPanel.jinit_1 <- function(this, imageProcessorInput) {
    JPanel.jinit_0(this)
    ImageUnifierJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        JR.send(this, "jm_setImageProcessorInput_1", imageProcessorInput)
    invisible(this)
}
ImageUnifierJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(ImageUnifierJPanel.jclass); ImageUnifierJPanel.jinit_1(this, jp1); this }

ImageUnifierJPanel.jvm_init_0 <- function(this) {
        jcaught1 <- tryCatch({
            imageProcessorInput <- JR.send(this, "jm_getImageProcessorInput_0")
            bufferedImageArray <- JR.send(imageProcessorInput, "jm_getBufferedImageArray_0")
            this$icon <- JR.newArray(NULL, JR.alength(bufferedImageArray))
            defaultListModel <- DefaultListModel.jnew_0()
            {
                index <- 0
                while (index < JR.alength(bufferedImageArray)) {
                width <- JR.send(JR.aget(bufferedImageArray, index), "jm_getWidth_0")
                height <- JR.send(JR.aget(bufferedImageArray, index), "jm_getHeight_0")
                newWidth <- 52
                oldRatio <- width / height
                newHeight <- JR.d2i((newWidth / oldRatio))
                iconBufferedImage <- JR.send(ImageUtil.jm_getInstance_0(), "jm_createBufferedImage_4", JR.aget(bufferedImageArray, index), newWidth, newHeight, TRUE)
                JR.aset(this$icon, index, ImageIconUnique.jnew_2(iconBufferedImage, index))
                JR.send(defaultListModel, "jm_addElement_1", JR.aget(this$icon, index))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this$imageJList, "jm_setModel_1", defaultListModel)
            JR.send(this, "jm_updateOnPropertiesChange_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_init_0", ImageUnifierJPanel.jvm_init_0)

ImageUnifierJPanel.jvm_updateImage_0 <- function(this) {
        jcaught1 <- tryCatch({
            bufferedImageArray <- JR.send(JR.send(this, "jm_getImageProcessorInput_0"), "jm_getBufferedImageArray_0")
            tempBufferedImageArray <- JR.newArray(NULL, JR.alength(bufferedImageArray))
            {
                index <- 0
                while (index < JR.alength(bufferedImageArray)) {
                indexedImageIcon <- JR.send(JR.send(this$imageJList, "jm_getModel_0"), "jm_getElementAt_1", index)
                bufferedImage <- JR.send(ImageUtil.jm_getInstance_0(), "jm_createBufferedImage_4", JR.aget(bufferedImageArray, JR.send(indexedImageIcon, "jm_getId_0")), JR.send(JR.send(this$imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getWidth_0"), JR.send(JR.send(this$imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getHeight_0"), FALSE)
                JR.aset(tempBufferedImageArray, index, bufferedImage)
                    index <- JR.i32(index + 1)
                }
            }
            totalImages <- JR.imul(JR.send(this$imageUnifierProperties, "jm_getRows_0"), JR.send(this$imageUnifierProperties, "jm_getColumns_0"))
            averageRatio <- JR.send(this$imagesRatioUtil, "jm_getAverage_2", tempBufferedImageArray, totalImages)
            averageRatioString <- JR.toString(averageRatio)
            if (JR.length(averageRatioString) > 4) {
                averageRatioString <- JR.substring(averageRatioString, 0, 4)
            }
            JR.send(this$avgRatioJTextField, "jm_setText_1", averageRatioString)
            JR.send(this$fudgeItJButton, "jm_setEnabled_1", FALSE)
            if (!JR.send(this$imagesRatioUtil, "jm_isEqual_2", tempBufferedImageArray, totalImages)) {
                if (this$isImageFillIn) {
                    JR.send(this$fudgeItJButton, "jm_setEnabled_1", TRUE)
                }
            }
            JR.send(this, "jm_updateImage_1", tempBufferedImageArray)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "updateImage", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_updateImage_0", ImageUnifierJPanel.jvm_updateImage_0)

ImageUnifierJPanel.jvm_updateImageWithFudgedImages_0 <- function(this) {
        jcaught1 <- tryCatch({
            bufferedImageArray <- JR.send(JR.send(this, "jm_getImageProcessorInput_0"), "jm_getBufferedImageArray_0")
            tempBufferedImageArray <- JR.newArray(NULL, JR.alength(bufferedImageArray))
            {
                index <- 0
                while (index < JR.alength(bufferedImageArray)) {
                indexedImageIcon <- JR.send(JR.send(this$imageJList, "jm_getModel_0"), "jm_getElementAt_1", index)
                bufferedImage <- JR.send(ImageUtil.jm_getInstance_0(), "jm_createBufferedImage_4", JR.aget(bufferedImageArray, JR.send(indexedImageIcon, "jm_getId_0")), JR.send(JR.send(this$imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getWidth_0"), JR.send(JR.send(this$imageUnifierProperties, "jm_getImageUnifierCell_0"), "jm_getHeight_0"), FALSE)
                JR.aset(tempBufferedImageArray, index, bufferedImage)
                    index <- JR.i32(index + 1)
                }
            }
            totalImages <- JR.imul(JR.send(this$imageUnifierProperties, "jm_getRows_0"), JR.send(this$imageUnifierProperties, "jm_getColumns_0"))
            averageRatio <- JR.send(this$imagesRatioUtil, "jm_getAverage_2", tempBufferedImageArray, totalImages)
            fudgedBufferedImageArray <- JR.send(this$imagesRatioUtil, "jm_fudge_3", tempBufferedImageArray, totalImages, averageRatio)
            JR.send(this, "jm_updateImage_1", fudgedBufferedImageArray)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "updateImageWithFudgedImages", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_updateImageWithFudgedImages_0", ImageUnifierJPanel.jvm_updateImageWithFudgedImages_0)

ImageUnifierJPanel.jvm_updateImage_1 <- function(this, tempBufferedImageArray) {
        this$result <- JR.send(ImageUnifierUtil.jm_getInstance_0(), "jm_getImage_2", tempBufferedImageArray, this$imageUnifierProperties)
        image <- ImageIcon.jnew_1(this$result)
        label <- JLabel.jnew_1(image)
        JR.send(JR.send(this$jScrollPane2, "jm_getViewport_0"), "jm_add_1", label)
        JR.send(this, "jm_updateUI_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_updateImage_1", ImageUnifierJPanel.jvm_updateImage_1)

ImageUnifierJPanel.jvm_updateOnPropertiesChange_0 <- function(this) {
        if (JR.send(JR.send(this$rowsJTextField, "jm_getText_0"), "jm_length_0") > 0 && JR.send(JR.send(this$columnsJTextField, "jm_getText_0"), "jm_length_0") > 0 && JR.send(JR.send(this$cellWidthJTextField, "jm_getText_0"), "jm_length_0") > 0 && JR.send(JR.send(this$cellHeightJTextField, "jm_getText_0"), "jm_length_0") > 0) {
            this$imageUnifierProperties <- ImageUnifierProperties.jnew_0()
            JR.send(this$imageUnifierProperties, "jm_setRows_1", JR.send(this$rowsJTextField, "jm_getText_0"))
            JR.send(this$imageUnifierProperties, "jm_setColumns_1", JR.send(this$columnsJTextField, "jm_getText_0"))
            imageUnifierCell <- ImageUnifierCell.jnew_2(JR.send(this$cellWidthJTextField, "jm_getText_0"), JR.send(this$cellHeightJTextField, "jm_getText_0"))
            JR.send(this$imageUnifierProperties, "jm_setImageUnifierCell_1", imageUnifierCell)
            cellRatio <- (JR.send(imageUnifierCell, "jm_getWidth_0") / JR.send(imageUnifierCell, "jm_getHeight_0"))
            cellRatioString <- JR.toString(cellRatio)
            if (JR.length(cellRatioString) > 4) {
                cellRatioString <- JR.substring(cellRatioString, 0, 4)
            }
            JR.send(this$cellRatioJTextField, "jm_setText_1", cellRatioString)
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_updateOnPropertiesChange_0", ImageUnifierJPanel.jvm_updateOnPropertiesChange_0)

ImageUnifierJPanel.jvm_initComponents_0 <- function(this) {
        commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
        this$jScrollPane1 <- JScrollPane.jnew_0()
        this$imageJList <- JList.jnew_0()
        this$jScrollPane2 <- JScrollPane.jnew_0()
        this$jPanel1 <- JPanel.jnew_0()
        this$jButton1 <- JButton.jnew_0()
        this$upJButton <- JButton.jnew_0()
        this$downJButton <- JButton.jnew_0()
        this$fudgeItJButton <- JButton.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$columnsJTextField <- JTextField.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        this$rowsJTextField <- JTextField.jnew_0()
        this$jLabel3 <- JLabel.jnew_0()
        this$cellWidthJTextField <- JTextField.jnew_0()
        this$jLabel4 <- JLabel.jnew_0()
        this$cellHeightJTextField <- JTextField.jnew_0()
        this$jLabel5 <- JLabel.jnew_0()
        this$cellRatioJTextField <- JTextField.jnew_0()
        this$jLabel6 <- JLabel.jnew_0()
        this$avgRatioJTextField <- JTextField.jnew_0()
        this$jButton2 <- JButton.jnew_0()
        this$jButtonOrder <- JButton.jnew_0()
        JR.send(this, "jm_setMinimumSize_1", Dimension.jnew_2(500, 375))
        JR.send(this, "jm_setPreferredSize_1", Dimension.jnew_2(0, 0))
        JR.send(this$imageJList, "jm_setMinimumSize_1", Dimension.jnew_2(50, 0))
        JR.send(this$jScrollPane1, "jm_setViewportView_1", this$imageJList)
        JR.send(this$jButton1, "jm_setText_1", "Save")
        JR.send(this$jButton1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jButton1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$upJButton, "jm_setText_1", "Up")
        JR.send(this$upJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_upJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$downJButton, "jm_setText_1", "Down")
        JR.send(this$downJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_downJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$fudgeItJButton, "jm_setText_1", "Fudge It!")
        JR.send(this$fudgeItJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_fudgeItJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel2, "jm_setText_1", "Columns:")
        JR.send(this$columnsJTextField, "jm_setText_1", JR.get(commonPhoneStrings, "TWO"))
        JR.send(this$columnsJTextField, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_columnsJTextFieldActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$columnsJTextField, "jm_addPropertyChangeListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() PropertyChangeListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_propertyChange_1", function(this, evt) {
                JR.send(this, "jm_columnsJTextFieldPropertyChange_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            PropertyChangeListener.jinit_0(jself)
            jself
        }))
        JR.send(this$columnsJTextField, "jm_addKeyListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() KeyAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_keyPressed_1", function(this, evt) {
                JR.send(this, "jm_columnsJTextFieldKeyPressed_1", evt)
})
            JR.defineMethod(jaclass, "jm_keyTyped_1", function(this, evt) {
                JR.send(this, "jm_columnsJTextFieldKeyTyped_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            KeyAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel1, "jm_setText_1", "Rows:")
        JR.send(this$rowsJTextField, "jm_setText_1", JR.get(commonPhoneStrings, "TWO"))
        JR.send(this$rowsJTextField, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_rowsJTextFieldActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel3, "jm_setText_1", "Cell Width:")
        JR.send(this$cellWidthJTextField, "jm_setText_1", "200")
        JR.send(this$cellWidthJTextField, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_cellWidthJTextFieldActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel4, "jm_setText_1", "Cell Height:")
        JR.send(this$cellHeightJTextField, "jm_setText_1", "150")
        JR.send(this$cellHeightJTextField, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_cellHeightJTextFieldActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jLabel5, "jm_setText_1", "Cell Ratio:")
        JR.send(this$cellRatioJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$jLabel6, "jm_setText_1", "Avg Image Ratio:")
        JR.send(this$avgRatioJTextField, "jm_setEditable_1", FALSE)
        JR.send(this$jButton2, "jm_setText_1", JR.get(this$commonStrings, "UPDATE"))
        JR.send(this$jButton2, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jButton2ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jButtonOrder, "jm_setText_1", "Order")
        JR.send(this$jButtonOrder, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageUnifierJPanel$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jButtonOrderActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        jPanel1Layout <- GroupLayout.jnew_1(this$jPanel1)
        JR.send(this$jPanel1, "jm_setLayout_1", jPanel1Layout)
        JR.send(jPanel1Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addComponent_4", this$jButton1, GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$upJButton, GroupLayout.jstatic_PREFERRED_SIZE(), 71, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 10, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$downJButton, GroupLayout.jstatic_PREFERRED_SIZE(), 70, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addComponent_5", this$fudgeItJButton, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel3), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 99, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addComponent_1", this$jLabel4), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 96, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addComponent_5", this$avgRatioJTextField, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$jLabel6, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$cellRatioJTextField, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$jLabel5, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$cellHeightJTextField, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$cellWidthJTextField, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$jButton2, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE()), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$jLabel2), "jm_addComponent_1", this$jLabel1)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_4", this$rowsJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 103, Short.jstatic_MAX_VALUE()), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$columnsJTextField, GroupLayout.jstatic_DEFAULT_SIZE(), 102, Short.jstatic_MAX_VALUE()), "jm_addGap_3", 1, 1, 1)))), "jm_addComponent_4", this$jButtonOrder, GroupLayout.jstatic_DEFAULT_SIZE(), 151, Short.jstatic_MAX_VALUE())), "jm_addContainerGap_0")))
        JR.send(jPanel1Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$jButton1), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$upJButton), "jm_addComponent_1", this$downJButton)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jButtonOrder), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$fudgeItJButton), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel2), "jm_addComponent_4", this$columnsJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_4", this$rowsJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel3), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$cellWidthJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel4), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$cellHeightJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jButton2), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_1", this$jLabel5), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$cellRatioJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addGap_3", 7, 7, 7), "jm_addComponent_1", this$jLabel6), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$avgRatioJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addGap_3", 66, 66, 66)))
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addComponent_4", this$jScrollPane1, GroupLayout.jstatic_PREFERRED_SIZE(), 84, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addComponent_4", this$jScrollPane2, GroupLayout.jstatic_DEFAULT_SIZE(), 527, Short.jstatic_MAX_VALUE())))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addComponent_5", this$jPanel1, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), 0, 445, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$jScrollPane2, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 445, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$jScrollPane1, JR.get(GroupLayout.jstatic_Alignment(), "LEADING"), GroupLayout.jstatic_DEFAULT_SIZE(), 445, Short.jstatic_MAX_VALUE())), "jm_addContainerGap_0")))
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_initComponents_0", ImageUnifierJPanel.jvm_initComponents_0)

ImageUnifierJPanel.jvm_jButton2ActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateOnPropertiesChange_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_jButton2ActionPerformed_1", ImageUnifierJPanel.jvm_jButton2ActionPerformed_1)

ImageUnifierJPanel.jvm_columnsJTextFieldKeyPressed_1 <- function(this, evt) {
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_columnsJTextFieldKeyPressed_1", ImageUnifierJPanel.jvm_columnsJTextFieldKeyPressed_1)

ImageUnifierJPanel.jvm_columnsJTextFieldKeyTyped_1 <- function(this, evt) {
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_columnsJTextFieldKeyTyped_1", ImageUnifierJPanel.jvm_columnsJTextFieldKeyTyped_1)

ImageUnifierJPanel.jvm_columnsJTextFieldPropertyChange_1 <- function(this, evt) {
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_columnsJTextFieldPropertyChange_1", ImageUnifierJPanel.jvm_columnsJTextFieldPropertyChange_1)

ImageUnifierJPanel.jvm_fudgeItJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateImageWithFudgedImages_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_fudgeItJButtonActionPerformed_1", ImageUnifierJPanel.jvm_fudgeItJButtonActionPerformed_1)

ImageUnifierJPanel.jvm_cellHeightJTextFieldActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateOnPropertiesChange_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_cellHeightJTextFieldActionPerformed_1", ImageUnifierJPanel.jvm_cellHeightJTextFieldActionPerformed_1)

ImageUnifierJPanel.jvm_cellWidthJTextFieldActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateOnPropertiesChange_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_cellWidthJTextFieldActionPerformed_1", ImageUnifierJPanel.jvm_cellWidthJTextFieldActionPerformed_1)

ImageUnifierJPanel.jvm_columnsJTextFieldActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateOnPropertiesChange_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_columnsJTextFieldActionPerformed_1", ImageUnifierJPanel.jvm_columnsJTextFieldActionPerformed_1)

ImageUnifierJPanel.jvm_rowsJTextFieldActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_updateOnPropertiesChange_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_rowsJTextFieldActionPerformed_1", ImageUnifierJPanel.jvm_rowsJTextFieldActionPerformed_1)

ImageUnifierJPanel.jvm_jButton1ActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            fileArray <- JR.send(this$imageProcessorInput, "jm_getFiles_0")
            file <- JR.aget(fileArray, 0)
            filePath <- JR.send(file, "jm_getAbsolutePath_0")
            extensionIndex <- JR.indexOf(filePath, JR.get(this$imageStrings, "PNG_EXTENSION"))
            filePath <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.substring(filePath, 0, extensionIndex)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "UNDERSCORE")), "jm_appendint_1", JR.send(this$imageUnifierProperties, "jm_getColumns_0")), "jm_append_1", "_By_"), "jm_appendint_1", JR.send(this$imageUnifierProperties, "jm_getRows_0")), "jm_append_1", "_Unified"), "jm_append_1", JR.get(this$imageStrings, "PNG_EXTENSION")))
            JR.send(this$logUtil, "jm_putF_3", JR.concat("New File Path: ", JR.str(filePath)), this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            outputFile <- File.jnew_1(filePath)
            JR.send(ImagePersistanceUtil.jm_getInstance_0(), "jm_saveWithBatik_2", FileWrapperUtil.jm_wrapFile_1(outputFile), this$result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "jButton1ActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_jButton1ActionPerformed_1", ImageUnifierJPanel.jvm_jButton1ActionPerformed_1)

ImageUnifierJPanel.jvm_downJButtonActionPerformed_1 <- function(this, evt) {
        index <- JR.send(this$imageJList, "jm_getSelectedIndex_0")
        defaultListModel <- JR.send(this$imageJList, "jm_getModel_0")
        if (index >= 0 && JR.i32(index + 1) < JR.send(defaultListModel, "jm_size_0")) {
            indexedImageIcon <- JR.send(defaultListModel, "jm_remove_1", index)
            JR.send(defaultListModel, "jm_insertElementAt_2", indexedImageIcon, JR.i32(index + 1))
            JR.send(this$imageJList, "jm_setSelectedIndex_1", JR.i32(index + 1))
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_downJButtonActionPerformed_1", ImageUnifierJPanel.jvm_downJButtonActionPerformed_1)

ImageUnifierJPanel.jvm_upJButtonActionPerformed_1 <- function(this, evt) {
        index <- JR.send(this$imageJList, "jm_getSelectedIndex_0")
        if (index > 0) {
            defaultListModel <- JR.send(this$imageJList, "jm_getModel_0")
            indexedImageIcon <- JR.send(defaultListModel, "jm_remove_1", index)
            JR.send(defaultListModel, "jm_insertElementAt_2", indexedImageIcon, JR.i32(index - 1))
            JR.send(this$imageJList, "jm_setSelectedIndex_1", JR.i32(index - 1))
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_upJButtonActionPerformed_1", ImageUnifierJPanel.jvm_upJButtonActionPerformed_1)

ImageUnifierJPanel.jvm_jButtonOrderActionPerformed_1 <- function(this, evt) {
        defaultListModel <- JR.send(this$imageJList, "jm_getModel_0")
        size <- JR.send(defaultListModel, "jm_size_0")
        last <- JR.i32(size - 1)
        {
            index <- last
            while (index >= 0) {
            indexedImageIcon <- JR.send(defaultListModel, "jm_remove_1", last)
            JR.send(defaultListModel, "jm_insertElementAt_2", indexedImageIcon, JR.i32(last - index))
                index <- JR.i32(index - 1)
            }
        }
        if (size > 0) {
            JR.send(this$imageJList, "jm_setSelectedIndex_1", 0)
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_jButtonOrderActionPerformed_1", ImageUnifierJPanel.jvm_jButtonOrderActionPerformed_1)

ImageUnifierJPanel.jvm_getImageProcessorInput_0 <- function(this) {
        return(this$imageProcessorInput)
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_getImageProcessorInput_0", ImageUnifierJPanel.jvm_getImageProcessorInput_0)

ImageUnifierJPanel.jvm_setImageProcessorInput_1 <- function(this, imageProcessorInput) {
        this$imageProcessorInput <- imageProcessorInput
        JR.send(this, "jm_init_0")
}
JR.defineMethod(ImageUnifierJPanel.jclass, "jm_setImageProcessorInput_1", ImageUnifierJPanel.jvm_setImageProcessorInput_1)



