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

ImageToolJFrame.jclass <- JR.newClass("ImageToolJFrame", function() JFrame.jclass, function() list(FileJDialogListenerInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, fileJDialog = NULL, imageProcessorInput = NULL, analysisActionJDialog = NULL, analyzeJMenuItem = NULL, blueJLabel = NULL, colorRangeJLabel = NULL, createStripImageJMenuItem = NULL, fileJMenu = NULL, generateSpriteSplitterMenuItem = NULL, generateRotationMenuItem = NULL, generateMirrorSpriteMenuItem = NULL, generateRotationSpriteJMenuItem = NULL, greenJLabel = NULL, jPanel1 = NULL, mainJMenuBar = NULL, maxBlueJTextField = NULL, maxGreenJTextField = NULL, maxJLabel = NULL, maxRedJTextField = NULL, minBlueJTextField = NULL, minGreenJTextField = NULL, minJLabel = NULL, minRedJTextField = NULL, mirrorJMenuItem = NULL, okJButton = NULL, openImageJMenuItem = NULL, processingJMenu = NULL, redJLabel = NULL, scaleImagesJMenuItem = NULL, canvasImagesJMenuItem = NULL, createIconImagesJMenuItem = NULL, titleJLabel = NULL), FALSE)
ImageToolJFrame.jcell_imageProcessorInputCompositeInterface <- NULL
ImageToolJFrame.jclinitDone <- FALSE
ImageToolJFrame.jclinit <- function() {
    if (!ImageToolJFrame.jclinitDone) {
        ImageToolJFrame.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface <- function() { ImageToolJFrame.jclinit(); ImageToolJFrame.jcell_imageProcessorInputCompositeInterface }
ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface <- function(jvalue) { ImageToolJFrame.jclinit(); ImageToolJFrame.jcell_imageProcessorInputCompositeInterface <<- jvalue; invisible(jvalue) }

ImageToolJFrame.jfields <- function(this) {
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

ImageToolJFrame.jinit_0 <- function(this) {
    JFrame.jinit_0(this)
    ImageToolJFrame.jfields(this)
        JR.send(this, "jm_initComponents_0")
        commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
        JR.send(this, "jm_setSize_2", 640, 480)
        JR.send(JR.send(this, "jm_getMaxRedJTextField_0"), "jm_setText_1", "255")
        JR.send(JR.send(this, "jm_getMaxGreenJTextField_0"), "jm_setText_1", "255")
        JR.send(JR.send(this, "jm_getMaxBlueJTextField_0"), "jm_setText_1", "255")
        JR.send(JR.send(this, "jm_getMinRedJTextField_0"), "jm_setText_1", JR.get(commonPhoneStrings, "ZERO"))
        JR.send(JR.send(this, "jm_getMinGreenJTextField_0"), "jm_setText_1", JR.get(commonPhoneStrings, "ZERO"))
        JR.send(JR.send(this, "jm_getMinBlueJTextField_0"), "jm_setText_1", JR.get(commonPhoneStrings, "ZERO"))
        this$fileJDialog <- FileJDialog.jnew_0()
        JR.send(this$fileJDialog, "jm_addFinishedListener_1", this)
    invisible(this)
}
ImageToolJFrame.jnew_0 <- function() { this <- JR.newObject(ImageToolJFrame.jclass); ImageToolJFrame.jinit_0(this); this }

ImageToolJFrame.jvm_initComponents_0 <- function(this) {
        this$analysisActionJDialog <- JDialog.jnew_0()
        this$titleJLabel <- JLabel.jnew_0()
        this$colorRangeJLabel <- JLabel.jnew_0()
        this$redJLabel <- JLabel.jnew_0()
        this$minJLabel <- JLabel.jnew_0()
        this$maxJLabel <- JLabel.jnew_0()
        this$greenJLabel <- JLabel.jnew_0()
        this$blueJLabel <- JLabel.jnew_0()
        this$minRedJTextField <- JTextField.jnew_0()
        this$maxRedJTextField <- JTextField.jnew_0()
        this$maxGreenJTextField <- JTextField.jnew_0()
        this$minBlueJTextField <- JTextField.jnew_0()
        this$maxBlueJTextField <- JTextField.jnew_0()
        this$okJButton <- JButton.jnew_0()
        this$minGreenJTextField <- JTextField.jnew_0()
        this$jPanel1 <- JPanel.jnew_0()
        this$mainJMenuBar <- JMenuBar.jnew_0()
        this$fileJMenu <- JMenu.jnew_0()
        this$openImageJMenuItem <- JMenuItem.jnew_0()
        this$processingJMenu <- JMenu.jnew_0()
        this$analyzeJMenuItem <- JMenuItem.jnew_0()
        this$generateSpriteSplitterMenuItem <- JMenuItem.jnew_0()
        this$generateRotationMenuItem <- JMenuItem.jnew_0()
        this$generateMirrorSpriteMenuItem <- JMenuItem.jnew_0()
        this$generateRotationSpriteJMenuItem <- JMenuItem.jnew_0()
        this$createStripImageJMenuItem <- JMenuItem.jnew_0()
        this$mirrorJMenuItem <- JMenuItem.jnew_0()
        this$scaleImagesJMenuItem <- JMenuItem.jnew_0()
        this$canvasImagesJMenuItem <- JMenuItem.jnew_0()
        this$createIconImagesJMenuItem <- JMenuItem.jnew_0()
        JR.send(this$analysisActionJDialog, "jm_setMinimumSize_1", Dimension.jnew_2(350, 250))
        JR.send(this$titleJLabel, "jm_setText_1", "              Color At Action Options            ")
        JR.send(this$colorRangeJLabel, "jm_setText_1", "Color Range")
        JR.send(this$redJLabel, "jm_setText_1", "Red:")
        JR.send(this$minJLabel, "jm_setText_1", "Minimum")
        JR.send(this$maxJLabel, "jm_setText_1", "Maximum")
        JR.send(this$greenJLabel, "jm_setText_1", "Green:")
        JR.send(this$blueJLabel, "jm_setText_1", "Blue:")
        JR.send(this$okJButton, "jm_setText_1", "OK")
        JR.send(this$okJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_okJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        analysisActionJDialogLayout <- GroupLayout.jnew_1(JR.send(this$analysisActionJDialog, "jm_getContentPane_0"))
        JR.send(JR.send(this$analysisActionJDialog, "jm_getContentPane_0"), "jm_setLayout_1", analysisActionJDialogLayout)
        JR.send(analysisActionJDialogLayout, "jm_setHorizontalGroup_1", JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", this$blueJLabel), "jm_add_1", this$greenJLabel), "jm_add_1", this$redJLabel), "jm_add_1", this$colorRangeJLabel)), "jm_add_3", 29, 29, 29), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_5", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING"), this$minJLabel, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), 58, Short.jstatic_MAX_VALUE()), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING"), FALSE), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), this$minBlueJTextField), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), this$minGreenJTextField), "jm_add_5", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), this$minRedJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), 42, Short.jstatic_MAX_VALUE()), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), this$okJButton))), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING")), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING"), FALSE), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), this$maxRedJTextField), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_add_3", 1, 1, 1), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", this$maxBlueJTextField), "jm_add_4", this$maxGreenJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), 43, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"))))), "jm_addPreferredGap_3", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED"), 17, Short.jstatic_MAX_VALUE())), "jm_add_5", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING"), this$maxJLabel, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), 61, Short.jstatic_MAX_VALUE())), "jm_addContainerGap_0")), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING"), JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_add_1", this$titleJLabel), "jm_add_3", 25, 25, 25)))))
        JR.send(analysisActionJDialogLayout, "jm_setVerticalGroup_1", JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createSequentialGroup_0"), "jm_add_1", this$titleJLabel), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "BASELINE")), "jm_add_1", this$minJLabel), "jm_add_1", this$colorRangeJLabel), "jm_add_1", this$maxJLabel)), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING")), "jm_add_1", this$redJLabel), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "BASELINE")), "jm_add_4", this$minRedJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_add_4", this$maxRedJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")))), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING")), "jm_add_1", this$greenJLabel), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "BASELINE")), "jm_add_4", this$minGreenJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_add_4", this$maxGreenJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")))), "jm_addPreferredGap_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "LayoutStyle"), "RELATED")), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING")), "jm_add_1", this$blueJLabel), "jm_add_1", JR.send(JR.send(JR.send(analysisActionJDialogLayout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "BASELINE")), "jm_add_4", this$minBlueJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_add_4", this$maxBlueJTextField, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")))), "jm_add_3", 16, 16, 16), "jm_add_1", this$okJButton), "jm_addContainerGap_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE())))
        JR.send(this, "jm_setDefaultCloseOperation_1", WindowConstants.jstatic_EXIT_ON_CLOSE())
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(this$jPanel1, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_1", this$jPanel1)
        JR.send(this$fileJMenu, "jm_setText_1", "File")
        JR.send(this$fileJMenu, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_fileJMenuActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$openImageJMenuItem, "jm_setText_1", "Open")
        JR.send(this$openImageJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_openImageJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$fileJMenu, "jm_add_1", this$openImageJMenuItem)
        JR.send(this$mainJMenuBar, "jm_add_1", this$fileJMenu)
        JR.send(this$processingJMenu, "jm_setText_1", "Processing")
        JR.send(this$processingJMenu, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_processingJMenuActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$analyzeJMenuItem, "jm_setText_1", "Image Analyze")
        JR.send(this$analyzeJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_analyzeJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$analyzeJMenuItem)
        JR.send(this$generateMirrorSpriteMenuItem, "jm_setText_1", "Mirror Sprite Generator")
        JR.send(this$generateMirrorSpriteMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateMirrorSpriteMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$generateMirrorSpriteMenuItem)
        JR.send(this$generateRotationSpriteJMenuItem, "jm_setText_1", "Rotation Sprite Generator")
        JR.send(this$generateRotationSpriteJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateRotationSpriteJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$generateRotationSpriteJMenuItem)
        JR.send(this$generateSpriteSplitterMenuItem, "jm_setText_1", "Sprite Splitter Generator")
        JR.send(this$generateSpriteSplitterMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateSpriteSplitterMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$generateSpriteSplitterMenuItem)
        JR.send(this$generateRotationMenuItem, "jm_setText_1", "Rotate Image Generator")
        JR.send(this$generateRotationMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_generateRotationMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$generateRotationMenuItem)
        JR.send(this$createStripImageJMenuItem, "jm_setText_1", "Multi Image Unifier")
        JR.send(this$createStripImageJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_createStripImageJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$createStripImageJMenuItem)
        JR.send(this$mirrorJMenuItem, "jm_setText_1", "Mirror Image(s)")
        JR.send(this$mirrorJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_mirrorJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$mirrorJMenuItem)
        JR.send(this$scaleImagesJMenuItem, "jm_setText_1", "Scale Image(s)")
        JR.send(this$scaleImagesJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_scaleImagesJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$scaleImagesJMenuItem)
        JR.send(this$canvasImagesJMenuItem, "jm_setText_1", "Canvas Image(s)")
        JR.send(this$canvasImagesJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_canvasImagesJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$canvasImagesJMenuItem)
        JR.send(this$createIconImagesJMenuItem, "jm_setText_1", "Create Icon Image(s)")
        JR.send(this$createIconImagesJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_createIconsJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$processingJMenu, "jm_add_1", this$createIconImagesJMenuItem)
        JR.send(this$mainJMenuBar, "jm_add_1", this$processingJMenu)
        JR.send(this, "jm_setJMenuBar_1", this$mainJMenuBar)
        JR.send(this, "jm_pack_0")
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_initComponents_0", ImageToolJFrame.jvm_initComponents_0)

ImageToolJFrame.jvm_createStripImageJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            imageUnifierJPanel <- ImageUnifierJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", imageUnifierJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(imageUnifierJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "createStripImageJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_createStripImageJMenuItemActionPerformed_1", ImageToolJFrame.jvm_createStripImageJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_okJButtonActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "okJButtonActionPerformed")
            imageAnalysisResultsArray <- JR.send(ImageAnalysis.jm_getInstance_0(), "jm_process_2", JR.send(this$imageProcessorInput, "jm_getBufferedImageArray_0"), JR.send(this, "jm_getColorRangeInterface_0"))
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", ImageAnalysisResultsJPanel.jnew_1(imageAnalysisResultsArray))
            JR.send(this$jPanel1, "jm_updateUI_0")
            JR.send(this$analysisActionJDialog, "jm_setVisible_1", FALSE)
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "okJButtonActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_okJButtonActionPerformed_1", ImageToolJFrame.jvm_okJButtonActionPerformed_1)

ImageToolJFrame.jvm_processingJMenuActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_processingJMenuActionPerformed_1", ImageToolJFrame.jvm_processingJMenuActionPerformed_1)

ImageToolJFrame.jvm_openImageJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "openImageJMenuItemActionPerformed")
            JR.send(this$fileJDialog, "jm_setVisible_1", TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "openImageJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_openImageJMenuItemActionPerformed_1", ImageToolJFrame.jvm_openImageJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_onFiles_1 <- function(this, files) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Reading ", JR.str(JR.alength(files)))), " files."), this, "onFiles")
            Arrays.jm_sort_2(files, local({
                jaclass <- JR.newClass("ImageToolJFrame$Anonymous", function() JObject.jclass, function() list(Comparator.jclass), list(), FALSE)
                JR.defineMethod(jaclass, "jm_compare_2", function(this, file1, file2) {
                    fileNameIndexValue1 <- JR.send(this, "jm_extractIndexNumberIfAnyFromFileName_1", JR.send(file1, "jm_getName_0"))
                    fileNameIndexValue2 <- JR.send(this, "jm_extractIndexNumberIfAnyFromFileName_1", JR.send(file2, "jm_getName_0"))
                    return(JR.i32(fileNameIndexValue1 - fileNameIndexValue2))
})
                JR.defineMethod(jaclass, "jm_extractIndexNumberIfAnyFromFileName_1", function(this, name) {
                    i <- 0
                    jcaught2 <- tryCatch({
                        start <- JR.i32(JR.lastIndexOf(name, utf8ToInt("_")) + 1)
                        end <- JR.lastIndexOf(name, utf8ToInt("."))
                        number <- JR.substring(name, start, end)
                        i <- Integer.jm_parseInt_1(number)
                        NULL
                    }, error = function(jerror) JR.caught(jerror))
                    if (!is.null(jcaught2)) {
                        if (JR.instanceOf(jcaught2, Exception.jclass)) {
                            e <- jcaught2
                        i <- 0
                        } else JR.throw(jcaught2)
                    }
                    return(i)
})
                jself <- JR.newObject(jaclass)
                jself$.jouter <- this
                jself
            }))
            bufferedImageArray <- JR.newArray(NULL, JR.alength(files))
            {
                index <- 0
                while (index < JR.alength(files)) {
                JR.aset(bufferedImageArray, index, ImageIO.jm_read_1(JR.aget(files, index)))
                if (is.null(JR.aget(bufferedImageArray, index))) {
                    JR.throw(Exception.jnew_1(JR.concat("Unable to read file: ", JR.str(JR.send(JR.aget(files, index), "jm_getPath_0")))))
                }
                    index <- JR.i32(index + 1)
                }
            }
            this$imageProcessorInput <- ImageProcessorInput.jnew_2(files, bufferedImageArray)
            JR.send(this$fileJDialog, "jm_setVisible_1", FALSE)
            if (!is.null(ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface())) {
                JR.send(ImageToolJFrame.jstatic_imageProcessorInputCompositeInterface(), "jm_setImageProcessorInput_1", this$imageProcessorInput)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "onFiles", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_onFiles_1", ImageToolJFrame.jvm_onFiles_1)

ImageToolJFrame.jvm_fileJMenuActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_fileJMenuActionPerformed_1", ImageToolJFrame.jvm_fileJMenuActionPerformed_1)

ImageToolJFrame.jvm_analyzeJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "analyzeJMenuItemActionPerformed")
            JR.send(this$analysisActionJDialog, "jm_setVisible_1", TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "analyzeJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_analyzeJMenuItemActionPerformed_1", ImageToolJFrame.jvm_analyzeJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_generateRotationSpriteJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            spriteImageJPanel <- RotationSpriteImageJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", spriteImageJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(spriteImageJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateRotationSpriteJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_generateRotationSpriteJMenuItemActionPerformed_1", ImageToolJFrame.jvm_generateRotationSpriteJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_generateSpriteSplitterMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            imageJPanel <- SpriteSplitterImageJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", imageJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(imageJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateRotationMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_generateSpriteSplitterMenuItemActionPerformed_1", ImageToolJFrame.jvm_generateSpriteSplitterMenuItemActionPerformed_1)

ImageToolJFrame.jvm_generateRotationMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            rotationImageJPanel <- RotationImageJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", rotationImageJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(rotationImageJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateRotationMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_generateRotationMenuItemActionPerformed_1", ImageToolJFrame.jvm_generateRotationMenuItemActionPerformed_1)

ImageToolJFrame.jvm_scaleImagesJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "scaleImagesJMenuItemActionPerformed")
            resizeImageJPanel <- ResizeImageJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", resizeImageJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(resizeImageJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "scaleImagesJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_scaleImagesJMenuItemActionPerformed_1", ImageToolJFrame.jvm_scaleImagesJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_createIconsJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "createIconsJMenuItemActionPerformed")
            createIconImagesJPanel <- CreateIconImagesJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", createIconImagesJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(createIconImagesJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "scaleImagesJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_createIconsJMenuItemActionPerformed_1", ImageToolJFrame.jvm_createIconsJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_canvasImagesJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "canvasImagesJMenuItemActionPerformed")
            resizeImageJPanel <- CanvasImageJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", resizeImageJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(resizeImageJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "scaleImagesJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_canvasImagesJMenuItemActionPerformed_1", ImageToolJFrame.jvm_canvasImagesJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_generateMirrorSpriteMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "generateMirrorSpriteJMenuItemActionPerformed")
            spriteImageJPanel <- MirrorSpriteImageJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", spriteImageJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(spriteImageJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateMirrorSpriteJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_generateMirrorSpriteMenuItemActionPerformed_1", ImageToolJFrame.jvm_generateMirrorSpriteMenuItemActionPerformed_1)

ImageToolJFrame.jvm_mirrorJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "generateMirrorJMenuItemActionPerformed")
            mirrorImageJPanel <- MirrorImageJPanel.jnew_1(this$imageProcessorInput)
            JR.send(this$jPanel1, "jm_removeAll_0")
            JR.send(this$jPanel1, "jm_add_1", mirrorImageJPanel)
            JR.send(this$jPanel1, "jm_updateUI_0")
            ImageToolJFrame.jsetstatic_imageProcessorInputCompositeInterface(mirrorImageJPanel)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateMirrorJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_mirrorJMenuItemActionPerformed_1", ImageToolJFrame.jvm_mirrorJMenuItemActionPerformed_1)

ImageToolJFrame.jvm_getColorRangeInterface_0 <- function(this) {
        colorRangeInterface <- ColorRange.jnew_0()
        JR.send(colorRangeInterface, "jm_setMinRed_1", JR.send(JR.send(JR.send(this, "jm_getMinRedJTextField_0"), "jm_getText_0"), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMaxRed_1", JR.send(JR.send(JR.send(this, "jm_getMaxRedJTextField_0"), "jm_getText_0"), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMinGreen_1", JR.send(JR.send(JR.send(this, "jm_getMinGreenJTextField_0"), "jm_getText_0"), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMaxGreen_1", JR.send(JR.send(JR.send(this, "jm_getMaxGreenJTextField_0"), "jm_getText_0"), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMinBlue_1", JR.send(JR.send(JR.send(this, "jm_getMinBlueJTextField_0"), "jm_getText_0"), "jm_intValue_0"))
        JR.send(colorRangeInterface, "jm_setMaxBlue_1", JR.send(JR.send(JR.send(this, "jm_getMaxBlueJTextField_0"), "jm_getText_0"), "jm_intValue_0"))
        return(colorRangeInterface)
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_getColorRangeInterface_0", ImageToolJFrame.jvm_getColorRangeInterface_0)

ImageToolJFrame.jvm_getMaxBlueJTextField_0 <- function(this) {
        return(this$maxBlueJTextField)
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_getMaxBlueJTextField_0", ImageToolJFrame.jvm_getMaxBlueJTextField_0)

ImageToolJFrame.jvm_setMaxBlueJTextField_1 <- function(this, maxBlueJTextField) {
        this$maxBlueJTextField <- this$maxBlueJTextField
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_setMaxBlueJTextField_1", ImageToolJFrame.jvm_setMaxBlueJTextField_1)

ImageToolJFrame.jvm_getMaxGreenJTextField_0 <- function(this) {
        return(this$maxGreenJTextField)
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_getMaxGreenJTextField_0", ImageToolJFrame.jvm_getMaxGreenJTextField_0)

ImageToolJFrame.jvm_setMaxGreenJTextField_1 <- function(this, maxGreenJTextField) {
        this$maxGreenJTextField <- this$maxGreenJTextField
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_setMaxGreenJTextField_1", ImageToolJFrame.jvm_setMaxGreenJTextField_1)

ImageToolJFrame.jvm_getMaxRedJTextField_0 <- function(this) {
        return(this$maxRedJTextField)
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_getMaxRedJTextField_0", ImageToolJFrame.jvm_getMaxRedJTextField_0)

ImageToolJFrame.jvm_setMaxRedJTextField_1 <- function(this, maxRedJTextField) {
        this$maxRedJTextField <- this$maxRedJTextField
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_setMaxRedJTextField_1", ImageToolJFrame.jvm_setMaxRedJTextField_1)

ImageToolJFrame.jvm_getMinBlueJTextField_0 <- function(this) {
        return(this$minBlueJTextField)
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_getMinBlueJTextField_0", ImageToolJFrame.jvm_getMinBlueJTextField_0)

ImageToolJFrame.jvm_setMinBlueJTextField_1 <- function(this, minBlueJTextField) {
        this$minBlueJTextField <- this$minBlueJTextField
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_setMinBlueJTextField_1", ImageToolJFrame.jvm_setMinBlueJTextField_1)

ImageToolJFrame.jvm_getMinGreenJTextField_0 <- function(this) {
        return(this$minGreenJTextField)
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_getMinGreenJTextField_0", ImageToolJFrame.jvm_getMinGreenJTextField_0)

ImageToolJFrame.jvm_setMinGreenJTextField_1 <- function(this, minGreenJTextField) {
        this$minGreenJTextField <- this$minGreenJTextField
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_setMinGreenJTextField_1", ImageToolJFrame.jvm_setMinGreenJTextField_1)

ImageToolJFrame.jvm_getMinRedJTextField_0 <- function(this) {
        return(this$minRedJTextField)
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_getMinRedJTextField_0", ImageToolJFrame.jvm_getMinRedJTextField_0)

ImageToolJFrame.jvm_setMinRedJTextField_1 <- function(this, minRedJTextField) {
        this$minRedJTextField <- this$minRedJTextField
}
JR.defineMethod(ImageToolJFrame.jclass, "jm_setMinRedJTextField_1", ImageToolJFrame.jvm_setMinRedJTextField_1)



