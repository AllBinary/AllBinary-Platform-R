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
# package org.allbinary.graphics.j2me

MyFrame.jclass <- JR.newClass("MyFrame", function() JFrame.jclass, function() list(FileJDialogListenerInterface.jclass, HashMapJDialogListenerInterface.jclass, KeyListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, guiLog = NULL, xslHelper = NULL, JAVA_TEMPLATE = NULL, SAVEEXTENSION = NULL, JAVAEXTENSION = NULL, fileJDialog = NULL, rotateJDialog = NULL, animateJButton = NULL, autoDamageJMenuItem = NULL, autoExplodeJMenuItem = NULL, autoGrowJMenuItem = NULL, autoRotateGenerationJMenuItem = NULL, autoSheildMenuItem = NULL, autoShrinkJMenuItem = NULL, centerJMenuItem = NULL, copyJMenuItem1 = NULL, exitJMenuItem = NULL, explodeAllJMenuItem = NULL, exportJMenuItem1 = NULL, fileJMenu = NULL, frameJMenu = NULL, generateJMenu = NULL, insertAfterJMenuItem = NULL, insertBeforeJMenuItem = NULL, jButton1 = NULL, jButton2 = NULL, jButton3 = NULL, jButton4 = NULL, jButton41 = NULL, jButton5 = NULL, jMenu1 = NULL, jMenuItem1 = NULL, jPanel1 = NULL, jTabbedPane = NULL, jToolBar1 = NULL, mainJPanel = NULL, menuJMenuBar = NULL, newJMenuItem = NULL, nextFrameJMenuItem = NULL, objectJMenu = NULL, openJButton = NULL, openJMenuItem = NULL, playJButton = NULL, previousFrameJMenuItem = NULL, removeJMenuItem = NULL, saveAsJMenuItem = NULL, saveJButton = NULL, saveJMenuItem = NULL, statusJPanel = NULL, stopJjButton = NULL, viewJMenu = NULL, zoomInJMenuItem = NULL, zoomOutJMenuItem = NULL), FALSE)
MyFrame.jcell_MAXWORKAREAS <- 0
MyFrame.jcell_numberOfWorkAreas <- 0
MyFrame.jcell_PATH <- NULL
MyFrame.jcell_SAVE_PATH <- NULL
MyFrame.jcell_TEMPLATE_EXPORT_PATH <- NULL
MyFrame.jcell_statusJLabel <- NULL
MyFrame.jclinitDone <- FALSE
MyFrame.jclinit <- function() {
    if (!MyFrame.jclinitDone) {
        MyFrame.jclinitDone <<- TRUE
        MyFrame.jcell_MAXWORKAREAS <<- 10
        MyFrame.jcell_numberOfWorkAreas <<- 0
        MyFrame.jcell_PATH <<- "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
        MyFrame.jcell_SAVE_PATH <<- JR.concat(JR.str(MyFrame.jstatic_PATH()), "/save")
        MyFrame.jcell_TEMPLATE_EXPORT_PATH <<- JR.concat(JR.str(MyFrame.jstatic_PATH()), "/templates/export")
    }
    invisible(NULL)
}
MyFrame.jstatic_MAXWORKAREAS <- function() { MyFrame.jclinit(); MyFrame.jcell_MAXWORKAREAS }
MyFrame.jsetstatic_MAXWORKAREAS <- function(jvalue) { MyFrame.jclinit(); MyFrame.jcell_MAXWORKAREAS <<- jvalue; invisible(jvalue) }
MyFrame.jstatic_numberOfWorkAreas <- function() { MyFrame.jclinit(); MyFrame.jcell_numberOfWorkAreas }
MyFrame.jsetstatic_numberOfWorkAreas <- function(jvalue) { MyFrame.jclinit(); MyFrame.jcell_numberOfWorkAreas <<- jvalue; invisible(jvalue) }
MyFrame.jstatic_PATH <- function() { MyFrame.jclinit(); MyFrame.jcell_PATH }
MyFrame.jsetstatic_PATH <- function(jvalue) { MyFrame.jclinit(); MyFrame.jcell_PATH <<- jvalue; invisible(jvalue) }
MyFrame.jstatic_SAVE_PATH <- function() { MyFrame.jclinit(); MyFrame.jcell_SAVE_PATH }
MyFrame.jsetstatic_SAVE_PATH <- function(jvalue) { MyFrame.jclinit(); MyFrame.jcell_SAVE_PATH <<- jvalue; invisible(jvalue) }
MyFrame.jstatic_TEMPLATE_EXPORT_PATH <- function() { MyFrame.jclinit(); MyFrame.jcell_TEMPLATE_EXPORT_PATH }
MyFrame.jsetstatic_TEMPLATE_EXPORT_PATH <- function(jvalue) { MyFrame.jclinit(); MyFrame.jcell_TEMPLATE_EXPORT_PATH <<- jvalue; invisible(jvalue) }
MyFrame.jstatic_statusJLabel <- function() { MyFrame.jclinit(); MyFrame.jcell_statusJLabel }
MyFrame.jsetstatic_statusJLabel <- function(jvalue) { MyFrame.jclinit(); MyFrame.jcell_statusJLabel <<- jvalue; invisible(jvalue) }

MyFrame.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$guiLog <- GuiLog.jm_getInstance_0()
    this$xslHelper <- XslHelper.jm_getInstance_0()
    this$JAVA_TEMPLATE <- "svgExport.xsl"
    this$SAVEEXTENSION <- ".gxml"
    this$JAVAEXTENSION <- ".javax"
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

MyFrame.jinit_0 <- function(this) {
    JFrame.jinit_0(this)
    MyFrame.jfields(this)
        JR.send(this, "jm_initComponents_0")
        JR.send(this, "jm_setSize_1", Dimension.jnew_2(550, 400))
        JR.send(this$mainJPanel, "jm_setSize_1", Dimension.jnew_2(550, 400))
        JR.send(this$jTabbedPane, "jm_setSize_1", Dimension.jnew_2(550, 400))
        this$fileJDialog <- FileJDialog.jnew_0()
        JR.send(this$fileJDialog, "jm_addFinishedListener_1", this)
        this$rotateJDialog <- RotateJDialog.jnew_2(this, FALSE)
    invisible(this)
}
MyFrame.jnew_0 <- function() { this <- JR.newObject(MyFrame.jclass); MyFrame.jinit_0(this); this }

MyFrame.jvm_initComponents_0 <- function(this) {
        this$jToolBar1 <- JToolBar.jnew_0()
        this$jButton2 <- JButton.jnew_0()
        this$saveJButton <- JButton.jnew_0()
        this$jButton1 <- JButton.jnew_0()
        this$openJButton <- JButton.jnew_0()
        this$jButton3 <- JButton.jnew_0()
        this$jButton4 <- JButton.jnew_0()
        this$jButton41 <- JButton.jnew_0()
        this$jButton5 <- JButton.jnew_0()
        this$animateJButton <- JButton.jnew_0()
        this$playJButton <- JButton.jnew_0()
        this$stopJjButton <- JButton.jnew_0()
        this$jPanel1 <- JPanel.jnew_0()
        this$mainJPanel <- JPanel.jnew_0()
        this$jTabbedPane <- JTabbedPane.jnew_0()
        this$statusJPanel <- JPanel.jnew_0()
        MyFrame.jsetstatic_statusJLabel(JLabel.jnew_0())
        this$menuJMenuBar <- JMenuBar.jnew_0()
        this$fileJMenu <- JMenu.jnew_0()
        this$newJMenuItem <- JMenuItem.jnew_0()
        this$openJMenuItem <- JMenuItem.jnew_0()
        this$saveJMenuItem <- JMenuItem.jnew_0()
        this$saveAsJMenuItem <- JMenuItem.jnew_0()
        this$exportJMenuItem1 <- JMenuItem.jnew_0()
        this$exitJMenuItem <- JMenuItem.jnew_0()
        this$viewJMenu <- JMenu.jnew_0()
        this$zoomInJMenuItem <- JMenuItem.jnew_0()
        this$zoomOutJMenuItem <- JMenuItem.jnew_0()
        this$objectJMenu <- JMenu.jnew_0()
        this$explodeAllJMenuItem <- JMenuItem.jnew_0()
        this$frameJMenu <- JMenu.jnew_0()
        this$previousFrameJMenuItem <- JMenuItem.jnew_0()
        this$nextFrameJMenuItem <- JMenuItem.jnew_0()
        this$removeJMenuItem <- JMenuItem.jnew_0()
        this$copyJMenuItem1 <- JMenuItem.jnew_0()
        this$insertAfterJMenuItem <- JMenuItem.jnew_0()
        this$insertBeforeJMenuItem <- JMenuItem.jnew_0()
        this$generateJMenu <- JMenu.jnew_0()
        this$centerJMenuItem <- JMenuItem.jnew_0()
        this$autoDamageJMenuItem <- JMenuItem.jnew_0()
        this$autoExplodeJMenuItem <- JMenuItem.jnew_0()
        this$autoGrowJMenuItem <- JMenuItem.jnew_0()
        this$jMenuItem1 <- JMenuItem.jnew_0()
        this$autoRotateGenerationJMenuItem <- JMenuItem.jnew_0()
        this$autoSheildMenuItem <- JMenuItem.jnew_0()
        this$autoShrinkJMenuItem <- JMenuItem.jnew_0()
        this$jMenu1 <- JMenu.jnew_0()
        JR.send(this, "jm_addWindowListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() WindowAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_windowClosing_1", function(this, evt) {
                JR.send(this, "jm_exitForm_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            WindowAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$jButton2, "jm_setText_1", "New")
        JR.send(this$jButton2, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jButton2ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jToolBar1, "jm_add_1", this$jButton2)
        JR.send(this$saveJButton, "jm_setText_1", "Save")
        JR.send(this$saveJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_saveJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jToolBar1, "jm_add_1", this$saveJButton)
        JR.send(this$jButton1, "jm_setText_1", "Export")
        JR.send(this$jButton1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jButton1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jToolBar1, "jm_add_1", this$jButton1)
        JR.send(this$openJButton, "jm_setText_1", "Open")
        JR.send(this$openJButton, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_openJButtonActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$jToolBar1, "jm_add_1", this$openJButton)
        JR.send(this$jButton3, "jm_setText_1", "Copy")
        JR.send(this$jToolBar1, "jm_add_1", this$jButton3)
        JR.send(this$jButton4, "jm_setText_1", "Insert Before")
        JR.send(this$jToolBar1, "jm_add_1", this$jButton4)
        JR.send(this$jButton41, "jm_setText_1", "Insert After")
        JR.send(this$jToolBar1, "jm_add_1", this$jButton41)
        JR.send(this$jButton5, "jm_setText_1", "Delete")
        JR.send(this$jToolBar1, "jm_add_1", this$jButton5)
        JR.send(this$animateJButton, "jm_setText_1", "AnimateEdit")
        JR.send(this$jToolBar1, "jm_add_1", this$animateJButton)
        JR.send(this$playJButton, "jm_setText_1", "Play")
        JR.send(this$playJButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_playJButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$jToolBar1, "jm_add_1", this$playJButton)
        JR.send(this$stopJjButton, "jm_setText_1", "Stop")
        JR.send(this$stopJjButton, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_stopJjButtonMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$jToolBar1, "jm_add_1", this$stopJjButton)
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_2", this$jToolBar1, BorderLayout.jstatic_NORTH())
        JR.send(this$jPanel1, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(this$mainJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(this$jTabbedPane, "jm_setMinimumSize_1", Dimension.jnew_2(550, 400))
        JR.send(this$jTabbedPane, "jm_addChangeListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ChangeListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_stateChanged_1", function(this, evt) {
                JR.send(this, "jm_jTabbedPaneStateChanged_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ChangeListener.jinit_0(jself)
            jself
        }))
        JR.send(this$mainJPanel, "jm_add_1", this$jTabbedPane)
        JR.send(this$jPanel1, "jm_add_1", this$mainJPanel)
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_2", this$jPanel1, BorderLayout.jstatic_CENTER())
        JR.send(this$statusJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 0))
        JR.send(MyFrame.jstatic_statusJLabel(), "jm_setText_1", "Status Bar")
        JR.send(this$statusJPanel, "jm_add_1", MyFrame.jstatic_statusJLabel())
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_add_2", this$statusJPanel, BorderLayout.jstatic_SOUTH())
        JR.send(this$fileJMenu, "jm_setText_1", "File")
        JR.send(this$fileJMenu, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_fileJMenuActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$newJMenuItem, "jm_setText_1", "New")
        JR.send(this$newJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_newJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$fileJMenu, "jm_add_1", this$newJMenuItem)
        JR.send(this$openJMenuItem, "jm_setText_1", "Open")
        JR.send(this$openJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_openJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$fileJMenu, "jm_add_1", this$openJMenuItem)
        JR.send(this$saveJMenuItem, "jm_setText_1", "Save")
        JR.send(this$saveJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_saveJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$fileJMenu, "jm_add_1", this$saveJMenuItem)
        JR.send(this$saveAsJMenuItem, "jm_setText_1", "SaveAs")
        JR.send(this$fileJMenu, "jm_add_1", this$saveAsJMenuItem)
        JR.send(this$exportJMenuItem1, "jm_setText_1", "Export")
        JR.send(this$exportJMenuItem1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_exportJMenuItem1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$fileJMenu, "jm_add_1", this$exportJMenuItem1)
        JR.send(this$exitJMenuItem, "jm_setText_1", "Exit")
        JR.send(this$exitJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_exitJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$fileJMenu, "jm_add_1", this$exitJMenuItem)
        JR.send(this$menuJMenuBar, "jm_add_1", this$fileJMenu)
        JR.send(this$viewJMenu, "jm_setText_1", "View")
        JR.send(this$zoomInJMenuItem, "jm_setText_1", "Zoom In")
        JR.send(this$zoomInJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_zoomInJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$viewJMenu, "jm_add_1", this$zoomInJMenuItem)
        JR.send(this$zoomOutJMenuItem, "jm_setText_1", "Zoom Out")
        JR.send(this$zoomOutJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_zoomOutJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$viewJMenu, "jm_add_1", this$zoomOutJMenuItem)
        JR.send(this$menuJMenuBar, "jm_add_1", this$viewJMenu)
        JR.send(this$objectJMenu, "jm_setText_1", "Objects")
        JR.send(this$explodeAllJMenuItem, "jm_setText_1", "Explode All")
        JR.send(this$explodeAllJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_explodeAllJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$objectJMenu, "jm_add_1", this$explodeAllJMenuItem)
        JR.send(this$menuJMenuBar, "jm_add_1", this$objectJMenu)
        JR.send(this$frameJMenu, "jm_setText_1", "Frame")
        JR.send(this$frameJMenu, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_frameJMenuActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$previousFrameJMenuItem, "jm_setText_1", "Previous")
        JR.send(this$frameJMenu, "jm_add_1", this$previousFrameJMenuItem)
        JR.send(this$nextFrameJMenuItem, "jm_setText_1", JR.get(CommonLabels.jm_getInstance_0(), "NEXT"))
        JR.send(this$frameJMenu, "jm_add_1", this$nextFrameJMenuItem)
        JR.send(this$removeJMenuItem, "jm_setText_1", "Remove")
        JR.send(this$frameJMenu, "jm_add_1", this$removeJMenuItem)
        JR.send(this$copyJMenuItem1, "jm_setText_1", "Copy")
        JR.send(this$frameJMenu, "jm_add_1", this$copyJMenuItem1)
        JR.send(this$insertAfterJMenuItem, "jm_setText_1", "Ins After")
        JR.send(this$frameJMenu, "jm_add_1", this$insertAfterJMenuItem)
        JR.send(this$insertBeforeJMenuItem, "jm_setText_1", "Ins Before")
        JR.send(this$frameJMenu, "jm_add_1", this$insertBeforeJMenuItem)
        JR.send(this$menuJMenuBar, "jm_add_1", this$frameJMenu)
        JR.send(this$generateJMenu, "jm_setText_1", "Generate")
        JR.send(this$centerJMenuItem, "jm_setText_1", "Center")
        JR.send(this$centerJMenuItem, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_centerJMenuItemActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$generateJMenu, "jm_add_1", this$centerJMenuItem)
        JR.send(this$autoDamageJMenuItem, "jm_setText_1", "Damage")
        JR.send(this$generateJMenu, "jm_add_1", this$autoDamageJMenuItem)
        JR.send(this$autoExplodeJMenuItem, "jm_setText_1", "Explode")
        JR.send(this$autoExplodeJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_autoExplodeJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$generateJMenu, "jm_add_1", this$autoExplodeJMenuItem)
        JR.send(this$autoGrowJMenuItem, "jm_setText_1", "Grow")
        JR.send(this$generateJMenu, "jm_add_1", this$autoGrowJMenuItem)
        JR.send(this$jMenuItem1, "jm_setText_1", "Mirror")
        JR.send(this$jMenuItem1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jMenuItem1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$generateJMenu, "jm_add_1", this$jMenuItem1)
        JR.send(this$autoRotateGenerationJMenuItem, "jm_setText_1", "Rotate")
        JR.send(this$autoRotateGenerationJMenuItem, "jm_addMouseListener_1", local({
            jaclass <- JR.newClass("MyFrame$Anonymous", function() MouseAdapter.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_mousePressed_1", function(this, evt) {
                JR.send(this, "jm_autoRotateGenerationJMenuItemMousePressed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            MouseAdapter.jinit_0(jself)
            jself
        }))
        JR.send(this$generateJMenu, "jm_add_1", this$autoRotateGenerationJMenuItem)
        JR.send(this$autoSheildMenuItem, "jm_setText_1", "Shield")
        JR.send(this$generateJMenu, "jm_add_1", this$autoSheildMenuItem)
        JR.send(this$autoShrinkJMenuItem, "jm_setText_1", "Shrink")
        JR.send(this$generateJMenu, "jm_add_1", this$autoShrinkJMenuItem)
        JR.send(this$menuJMenuBar, "jm_add_1", this$generateJMenu)
        JR.send(this$jMenu1, "jm_setText_1", "Help")
        JR.send(this$menuJMenuBar, "jm_add_1", this$jMenu1)
        JR.send(this, "jm_setJMenuBar_1", this$menuJMenuBar)
        JR.send(this, "jm_pack_0")
}
JR.defineMethod(MyFrame.jclass, "jm_initComponents_0", MyFrame.jvm_initComponents_0)

MyFrame.jvm_explodeAllJMenuItemMousePressed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            MyCanvasEventService.jm_fire_1(MyCanvasEvent.jnew_1(MyCanvasEventSource.jnew_2(MyCanvasEventService.jstatic_EXPLODE(), NULL)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "explodeAllJMenuItemMousePressed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_explodeAllJMenuItemMousePressed_1", MyFrame.jvm_explodeAllJMenuItemMousePressed_1)

MyFrame.jvm_autoExplodeJMenuItemMousePressed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            MyCanvasEventService.jm_fire_1(MyCanvasEvent.jnew_1(MyCanvasEventSource.jnew_2(MyCanvasEventService.jstatic_AUTOEXPLODE(), NULL)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "autoExplodeJMenuItemMousePressed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_autoExplodeJMenuItemMousePressed_1", MyFrame.jvm_autoExplodeJMenuItemMousePressed_1)

MyFrame.jvm_stopJjButtonMousePressed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getSelectedWorkArea_0"), "jm_stop_0")
}
JR.defineMethod(MyFrame.jclass, "jm_stopJjButtonMousePressed_1", MyFrame.jvm_stopJjButtonMousePressed_1)

MyFrame.jvm_playJButtonMousePressed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getSelectedWorkArea_0"), "jm_play_0")
}
JR.defineMethod(MyFrame.jclass, "jm_playJButtonMousePressed_1", MyFrame.jvm_playJButtonMousePressed_1)

MyFrame.jvm_autoRotateGenerationJMenuItemMousePressed_1 <- function(this, evt) {
        JR.send(this$rotateJDialog, "jm_setVisible_1", TRUE)
}
JR.defineMethod(MyFrame.jclass, "jm_autoRotateGenerationJMenuItemMousePressed_1", MyFrame.jvm_autoRotateGenerationJMenuItemMousePressed_1)

MyFrame.jvm_zoomOutJMenuItemMousePressed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getSelectedWorkArea_0"), "jm_changeZoom_1", JR.i32(-1))
}
JR.defineMethod(MyFrame.jclass, "jm_zoomOutJMenuItemMousePressed_1", MyFrame.jvm_zoomOutJMenuItemMousePressed_1)

MyFrame.jvm_zoomInJMenuItemMousePressed_1 <- function(this, evt) {
        JR.send(JR.send(this, "jm_getSelectedWorkArea_0"), "jm_changeZoom_1", 1)
}
JR.defineMethod(MyFrame.jclass, "jm_zoomInJMenuItemMousePressed_1", MyFrame.jvm_zoomInJMenuItemMousePressed_1)

MyFrame.jvm_openJMenuItemActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_openGraphics_0")
}
JR.defineMethod(MyFrame.jclass, "jm_openJMenuItemActionPerformed_1", MyFrame.jvm_openJMenuItemActionPerformed_1)

MyFrame.jvm_exportJMenuItem1ActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_export_0")
}
JR.defineMethod(MyFrame.jclass, "jm_exportJMenuItem1ActionPerformed_1", MyFrame.jvm_exportJMenuItem1ActionPerformed_1)

MyFrame.jvm_saveJMenuItemMousePressed_1 <- function(this, evt) {
        JR.send(this, "jm_save_0")
}
JR.defineMethod(MyFrame.jclass, "jm_saveJMenuItemMousePressed_1", MyFrame.jvm_saveJMenuItemMousePressed_1)

MyFrame.jvm_jTabbedPaneStateChanged_1 <- function(this, evt) {
        JR.send(this, "jm_updateSelectedWorkArea_0")
}
JR.defineMethod(MyFrame.jclass, "jm_jTabbedPaneStateChanged_1", MyFrame.jvm_jTabbedPaneStateChanged_1)

MyFrame.jvm_frameJMenuActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(MyFrame.jclass, "jm_frameJMenuActionPerformed_1", MyFrame.jvm_frameJMenuActionPerformed_1)

MyFrame.jvm_exitJMenuItemActionPerformed_1 <- function(this, evt) {
        System.jm_exit_1(0)
}
JR.defineMethod(MyFrame.jclass, "jm_exitJMenuItemActionPerformed_1", MyFrame.jvm_exitJMenuItemActionPerformed_1)

MyFrame.jvm_newJMenuItemActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_newGraphics_0")
}
JR.defineMethod(MyFrame.jclass, "jm_newJMenuItemActionPerformed_1", MyFrame.jvm_newJMenuItemActionPerformed_1)

MyFrame.jvm_fileJMenuActionPerformed_1 <- function(this, evt) {
}
JR.defineMethod(MyFrame.jclass, "jm_fileJMenuActionPerformed_1", MyFrame.jvm_fileJMenuActionPerformed_1)

MyFrame.jvm_exitForm_1 <- function(this, evt) {
        System.jm_exit_1(0)
}
JR.defineMethod(MyFrame.jclass, "jm_exitForm_1", MyFrame.jvm_exitForm_1)

MyFrame.jvm_openJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_openGraphics_0")
}
JR.defineMethod(MyFrame.jclass, "jm_openJButtonActionPerformed_1", MyFrame.jvm_openJButtonActionPerformed_1)

MyFrame.jvm_jButton2ActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_newGraphics_0")
}
JR.defineMethod(MyFrame.jclass, "jm_jButton2ActionPerformed_1", MyFrame.jvm_jButton2ActionPerformed_1)

MyFrame.jvm_centerJMenuItemActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            MyCanvasEventService.jm_fire_1(MyCanvasEvent.jnew_1(MyCanvasEventSource.jnew_2(MyCanvasEventService.jstatic_CENTER(), NULL)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "centerJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_centerJMenuItemActionPerformed_1", MyFrame.jvm_centerJMenuItemActionPerformed_1)

MyFrame.jvm_saveJButtonActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_save_0")
}
JR.defineMethod(MyFrame.jclass, "jm_saveJButtonActionPerformed_1", MyFrame.jvm_saveJButtonActionPerformed_1)

MyFrame.jvm_jButton1ActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_export_0")
}
JR.defineMethod(MyFrame.jclass, "jm_jButton1ActionPerformed_1", MyFrame.jvm_jButton1ActionPerformed_1)

MyFrame.jvm_jMenuItem1ActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(this, "jm_getSelectedWorkArea_0"), "jm_autoMirror_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "centerJMenuItemActionPerformed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_jMenuItem1ActionPerformed_1", MyFrame.jvm_jMenuItem1ActionPerformed_1)

MyFrame.jvm_onFiles_1 <- function(this, files) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Reading: ", JR.str(files)), this, "onFiles")
            {
                index <- 0
                while (index < JR.alength(files)) {
                document <- JR.send(DomHelper.jm_getInstance_0(), "jm_createDocument_1", JR.aget(files, index))
                workAreaJPanel <- WorkAreaJPanel.jnew_2(WorkAreaDom.jnew_1(document), JR.send(this, "jm_getSize_0"))
                JR.send(workAreaJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 1))
                JR.send(this, "jm_add_1", workAreaJPanel)
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this$fileJDialog, "jm_setVisible_1", FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "onFiles", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_onFiles_1", MyFrame.jvm_onFiles_1)

MyFrame.jvm_newGraphics_0 <- function(this) {
        jcaught1 <- tryCatch({
            newName <- JR.concat("graphic", JR.str(MyFrame.jstatic_numberOfWorkAreas()))
            dim <- JR.send(this, "jm_getSize_0")
            newDialog <- NewWorkAreaJDialog.jnew_4(this, FALSE, dim, newName)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_MENUEVENT())) {
                JR.send(this$guiLog, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "newJMenuItemActionPerformed", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_newGraphics_0", MyFrame.jvm_newGraphics_0)

MyFrame.jvm_openGraphics_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", "Starting", this, "openImageJMenuItemActionPerformed")
            JR.send(this$fileJDialog, "jm_setVisible_1", TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_MENUEVENT())) {
                JR.send(this$guiLog, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "open", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_openGraphics_0", MyFrame.jvm_openGraphics_0)

MyFrame.jvm_export_0 <- function(this) {
        jcaught1 <- tryCatch({
            workAreaJPanel <- JR.send(this$jTabbedPane, "jm_getSelectedComponent_0")
            file <- File.jnew_1(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(MyFrame.jstatic_SAVE_PATH()), "/")), JR.str(JR.send(workAreaJPanel, "jm_getName_0")))), JR.str(this$JAVAEXTENSION)))
            document <- JR.send(workAreaJPanel, "jm_toDocument_0")
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Export: ", JR.str(JR.send(DomHelper.jm_getInstance_0(), "jm_toString_1", document))), this, "exportJMenuItem1ActionPerformed")
            JR.send(this$xslHelper, "jm_export_3", file, JR.concat(JR.str(JR.concat(JR.str(MyFrame.jstatic_TEMPLATE_EXPORT_PATH()), "/")), JR.str(this$JAVA_TEMPLATE)), document)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_MENUEVENT())) {
                JR.send(this$guiLog, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "export", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_export_0", MyFrame.jvm_export_0)

MyFrame.jvm_save_0 <- function(this) {
        jcaught1 <- tryCatch({
            workAreaJPanel <- JR.send(this$jTabbedPane, "jm_getSelectedComponent_0")
            JR.send(DomHelper.jm_getInstance_0(), "jm_save_2", File.jnew_1(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(MyFrame.jstatic_SAVE_PATH()), "/")), JR.str(JR.send(workAreaJPanel, "jm_getName_0")))), JR.str(this$SAVEEXTENSION))), JR.send(workAreaJPanel, "jm_toDocument_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_MENUEVENT())) {
                JR.send(this$guiLog, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "SAVE"), e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_save_0", MyFrame.jvm_save_0)

MyFrame.jvm_onHashMap_1 <- function(this, hashMap) {
        angleIncrementInteger <- JR.send(hashMap, "jm_get_1", Integer.jm_valueOf_1(0))
        totalRotationInteger <- JR.send(hashMap, "jm_get_1", Integer.jm_valueOf_1(1))
        JR.send(JR.send(this, "jm_getSelectedWorkArea_0"), "jm_autoRotate_2", JR.send(angleIncrementInteger, "jm_intValue_0"), JR.send(totalRotationInteger, "jm_intValue_0"))
}
JR.defineMethod(MyFrame.jclass, "jm_onHashMap_1", MyFrame.jvm_onHashMap_1)

MyFrame.jvm_getSelectedWorkArea_0 <- function(this) {
        return(JR.send(this$jTabbedPane, "jm_getSelectedComponent_0"))
}
JR.defineMethod(MyFrame.jclass, "jm_getSelectedWorkArea_0", MyFrame.jvm_getSelectedWorkArea_0)

MyFrame.jvm_updateSelectedWorkArea_0 <- function(this) {
        numberOfTabs <- JR.send(this$jTabbedPane, "jm_getTabCount_0")
        {
            index <- 0
            while (index < numberOfTabs) {
            workAreaJPanel <- JR.send(this$jTabbedPane, "jm_getComponentAt_1", index)
            JR.send(workAreaJPanel, "jm_deselect_0")
                index <- JR.i32(index + 1)
            }
        }
        workAreaJPanel <- JR.send(this$jTabbedPane, "jm_getSelectedComponent_0")
        if (!is.null(workAreaJPanel)) {
            JR.send(workAreaJPanel, "jm_select_0")
        }
}
JR.defineMethod(MyFrame.jclass, "jm_updateSelectedWorkArea_0", MyFrame.jvm_updateSelectedWorkArea_0)

MyFrame.jvm_add_1 <- function(this, newCanvasInterface) {
        jcaught1 <- tryCatch({
            MyFrame.jsetstatic_numberOfWorkAreas(JR.i32(MyFrame.jstatic_numberOfWorkAreas() + 1))
            if (MyFrame.jstatic_numberOfWorkAreas() == MyFrame.jstatic_MAXWORKAREAS()) {
                JR.throw(Exception.jnew_0())
            }
            JR.send(this$jTabbedPane, "jm_addTab_2", JR.send(newCanvasInterface, "jm_getName_0"), newCanvasInterface)
            JR.send(this$jTabbedPane, "jm_setSelectedComponent_1", newCanvasInterface)
            animationThread <- Thread.jnew_1(newCanvasInterface)
            JR.send(animationThread, "jm_start_0")
            JR.send(this, "jm_updateSelectedWorkArea_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (LOGGING.jm_contains_1(LOGGING.jstatic_GRAPHICSCREATION())) {
                JR.send(this$guiLog, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "addNewCanvas", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MyFrame.jclass, "jm_add_1", MyFrame.jvm_add_1)

MyFrame.jvm_keyPressed_1 <- function(this, keyEvent) {
        JR.send(JR.send(this, "jm_getSelectedWorkArea_0"), "jm_keyPressed_1", keyEvent)
}
JR.defineMethod(MyFrame.jclass, "jm_keyPressed_1", MyFrame.jvm_keyPressed_1)

MyFrame.jvm_keyReleased_1 <- function(this, keyEvent) {
}
JR.defineMethod(MyFrame.jclass, "jm_keyReleased_1", MyFrame.jvm_keyReleased_1)

MyFrame.jvm_keyTyped_1 <- function(this, keyEvent) {
}
JR.defineMethod(MyFrame.jclass, "jm_keyTyped_1", MyFrame.jvm_keyTyped_1)

MyFrame.jm_main_1 <- function(args) {
        jcaught1 <- tryCatch({
            AngleFactory.jm_getInstance_0()
            JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_init_0")
            JR.send(MyFrame.jnew_0(), "jm_show_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            logUtil <- LogUtil.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(CommonStrings.jm_getInstance_0(), "EXCEPTION"), NULL, "main", e)
            } else JR.throw(jcaught1)
        }
}



