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

ImageJPanel.jclass <- JR.newClass("ImageJPanel", function() JPanel.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, canvasStrings = NULL, isDrawn = FALSE, bufferedImage = NULL), FALSE)
ImageJPanel.jclinitDone <- FALSE
ImageJPanel.jclinit <- function() {
    if (!ImageJPanel.jclinitDone) {
        ImageJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageJPanel.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$canvasStrings <- CanvasStrings.jm_getInstance_0()
    this$isDrawn <- FALSE
    invisible(NULL)
    invisible(NULL)
}

ImageJPanel.jinit_1 <- function(this, bufferedImage) {
    JPanel.jinit_0(this)
    ImageJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
        this$bufferedImage <- bufferedImage
        JR.send(this, "jm_setSize_2", JR.send(this$bufferedImage, "jm_getWidth_1", NULL), JR.send(this$bufferedImage, "jm_getHeight_1", NULL))
    invisible(this)
}
ImageJPanel.jnew_1 <- function(jp1) { this <- JR.newObject(ImageJPanel.jclass); ImageJPanel.jinit_1(this, jp1); this }

ImageJPanel.jvm_paint_1 <- function(this, graphics) {
        if (!this$isDrawn) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$canvasStrings, "PAINT"))
            JR.send(graphics, "jm_drawImage_6", this$bufferedImage, 0, 0, JR.send(this$bufferedImage, "jm_getWidth_1", NULL), JR.send(this$bufferedImage, "jm_getHeight_1", NULL), NULL)
            this$isDrawn <- TRUE
        }
}
JR.defineMethod(ImageJPanel.jclass, "jm_paint_1", ImageJPanel.jvm_paint_1)

ImageJPanel.jvm_initComponents_0 <- function(this) {
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 400, Short.jstatic_MAX_VALUE()))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGap_3", 0, 300, Short.jstatic_MAX_VALUE()))
}
JR.defineMethod(ImageJPanel.jclass, "jm_initComponents_0", ImageJPanel.jvm_initComponents_0)



