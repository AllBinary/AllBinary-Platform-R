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
# package org.allbinary.gui.dialog

FileJDialog.jclass <- JR.newClass("FileJDialog", function() JDialog.jclass, function() list(),
    list(logUtil = NULL, finishedListenerInterface = NULL, jFileChooser1 = NULL), FALSE)
FileJDialog.jclinitDone <- FALSE
FileJDialog.jclinit <- function() {
    if (!FileJDialog.jclinitDone) {
        FileJDialog.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FileJDialog.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

FileJDialog.jinit_0 <- function(this) {
        JDialog.jinit_0(this)
        FileJDialog.jfields(this)
        JR.send(this, "jm_initComponents_0")
        JR.send(JR.send(this, "jm_getJFileChooser1_0"), "jm_setMultiSelectionEnabled_1", TRUE)
    invisible(this)
}
FileJDialog.jnew_0 <- function() { this <- JR.newObject(FileJDialog.jclass); FileJDialog.jinit_0(this); this }

FileJDialog.jinit_2 <- function(this, parent, modal) {
        JDialog.jinit_2(this, parent, modal)
        FileJDialog.jfields(this)
        JR.send(this, "jm_initComponents_0")
        JR.send(JR.send(this, "jm_getJFileChooser1_0"), "jm_setMultiSelectionEnabled_1", TRUE)
    invisible(this)
}
FileJDialog.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(FileJDialog.jclass); FileJDialog.jinit_2(this, jp1, jp2); this }

FileJDialog.jvm_addFinishedListener_1 <- function(this, finishedListenerInterface) {
        this$finishedListenerInterface <- finishedListenerInterface
}
JR.defineMethod(FileJDialog.jclass, "jm_addFinishedListener_1", FileJDialog.jvm_addFinishedListener_1)

FileJDialog.jvm_initComponents_0 <- function(this) {
        this$jFileChooser1 <- JFileChooser.jnew_0()
        JR.send(this, "jm_setDefaultCloseOperation_1", WindowConstants.jstatic_DISPOSE_ON_CLOSE())
        JR.send(this$jFileChooser1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("FileJDialog$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jFileChooser1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        layout <- GroupLayout.jnew_1(JR.send(this, "jm_getContentPane_0"))
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "TRAILING"), JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE()), "jm_add_4", this$jFileChooser1, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addContainerGap_0")))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "LEADING")), "jm_add_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_add_4", this$jFileChooser1, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE"), 357, JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "PREFERRED_SIZE")), "jm_addContainerGap_2", JR.get(JR.get(JR.get(org.jstatic_jdesktop(), "layout"), "GroupLayout"), "DEFAULT_SIZE"), Short.jstatic_MAX_VALUE())))
        JR.send(this, "jm_pack_0")
}
JR.defineMethod(FileJDialog.jclass, "jm_initComponents_0", FileJDialog.jvm_initComponents_0)

FileJDialog.jvm_jFileChooser1ActionPerformed_1 <- function(this, evt) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Starting Action Command: ", JR.str(JR.send(evt, "jm_getActionCommand_0"))), this, "ActionPerformed")
        files <- JR.send(JR.send(this, "jm_getJFileChooser1_0"), "jm_getSelectedFiles_0")
        if (JR.same(JR.send(evt, "jm_getActionCommand_0"), JR.get(JR.send(this, "jm_getJFileChooser1_0"), "CANCEL_SELECTION"))) {
            JR.send(this, "jm_setVisible_1", FALSE)
        }
        if (JR.same(JR.send(evt, "jm_getActionCommand_0"), JR.get(JR.send(this, "jm_getJFileChooser1_0"), "APPROVE_SELECTION"))) {
            if (!is.null(files) && JR.alength(files) > 0) {
                JR.send(this$finishedListenerInterface, "jm_onFiles_1", files)
            }
        }
}
JR.defineMethod(FileJDialog.jclass, "jm_jFileChooser1ActionPerformed_1", FileJDialog.jvm_jFileChooser1ActionPerformed_1)

FileJDialog.jm_main_1 <- function(args) {
        EventQueue.jm_invokeLater_1(local({
            jaclass <- JR.newClass("FileJDialog$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                JR.send(FileJDialog.jnew_2(JFrame.jnew_0(), TRUE), "jm_setVisible_1", TRUE)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- NULL
            ARunnable.jinit_0(jself)
            jself
        }))
}

FileJDialog.jvm_getJFileChooser1_0 <- function(this) {
        return(this$jFileChooser1)
}
JR.defineMethod(FileJDialog.jclass, "jm_getJFileChooser1_0", FileJDialog.jvm_getJFileChooser1_0)

FileJDialog.jvm_setJFileChooser1_1 <- function(this, jFileChooser1) {
        this$jFileChooser1 <- jFileChooser1
}
JR.defineMethod(FileJDialog.jclass, "jm_setJFileChooser1_1", FileJDialog.jvm_setJFileChooser1_1)



