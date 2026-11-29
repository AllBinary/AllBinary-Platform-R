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

BasicTextJDialog.jclass <- JR.newClass("BasicTextJDialog", function() JDialog.jclass, function() list(),
    list(closeListenerInterface = NULL, jButton1 = NULL, textJLabel = NULL), FALSE)
BasicTextJDialog.jclinitDone <- FALSE
BasicTextJDialog.jclinit <- function() {
    if (!BasicTextJDialog.jclinitDone) {
        BasicTextJDialog.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTextJDialog.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicTextJDialog.jinit_3 <- function(this, parent, modal, text) {
        JDialog.jinit_2(this, parent, modal)
        BasicTextJDialog.jfields(this)
        JR.send(this, "jm_initComponents_0")
        JR.send(this, "jm_setText_1", text)
    invisible(this)
}
BasicTextJDialog.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicTextJDialog.jclass); BasicTextJDialog.jinit_3(this, jp1, jp2, jp3); this }

BasicTextJDialog.jinit_1 <- function(this, text) {
    JDialog.jinit_0(this)
    BasicTextJDialog.jfields(this)
        JR.send(this, "jm_initComponents_0")
        JR.send(this$textJLabel, "jm_setText_1", text)
    invisible(this)
}
BasicTextJDialog.jnew_1 <- function(jp1) { this <- JR.newObject(BasicTextJDialog.jclass); BasicTextJDialog.jinit_1(this, jp1); this }

BasicTextJDialog.jvm_setText_1 <- function(this, text) {
        JR.send(this$textJLabel, "jm_setText_1", text)
}
JR.defineMethod(BasicTextJDialog.jclass, "jm_setText_1", BasicTextJDialog.jvm_setText_1)

BasicTextJDialog.jvm_addCloseListener_1 <- function(this, closeListenerInterface) {
        this$closeListenerInterface <- closeListenerInterface
}
JR.defineMethod(BasicTextJDialog.jclass, "jm_addCloseListener_1", BasicTextJDialog.jvm_addCloseListener_1)

BasicTextJDialog.jvm_initComponents_0 <- function(this) {
        this$jButton1 <- JButton.jnew_0()
        this$textJLabel <- JLabel.jnew_0()
        JR.send(this, "jm_setDefaultCloseOperation_1", WindowConstants.jstatic_DISPOSE_ON_CLOSE())
        JR.send(this$jButton1, "jm_setText_1", "OK")
        JR.send(this$jButton1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("BasicTextJDialog$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jButton1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        JR.send(this$textJLabel, "jm_setText_1", "No Text Set")
        layout <- GroupLayout.jnew_1(JR.send(this, "jm_getContentPane_0"))
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGap_3", 80, 80, 80), "jm_addComponent_1", this$jButton1)), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_4", this$textJLabel, GroupLayout.jstatic_DEFAULT_SIZE(), 184, Short.jstatic_MAX_VALUE()))), "jm_addContainerGap_0")))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addGap_3", 20, 20, 20), "jm_addComponent_4", this$textJLabel, GroupLayout.jstatic_PREFERRED_SIZE(), 20, GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addGap_3", 30, 30, 30), "jm_addComponent_1", this$jButton1)))
        JR.send(this, "jm_pack_0")
}
JR.defineMethod(BasicTextJDialog.jclass, "jm_initComponents_0", BasicTextJDialog.jvm_initComponents_0)

BasicTextJDialog.jvm_jButton1ActionPerformed_1 <- function(this, evt) {
        JR.send(this, "jm_setVisible_1", FALSE)
        if (!is.null(this$closeListenerInterface)) {
            JR.send(this$closeListenerInterface, "jm_onClose_0")
        }
}
JR.defineMethod(BasicTextJDialog.jclass, "jm_jButton1ActionPerformed_1", BasicTextJDialog.jvm_jButton1ActionPerformed_1)

BasicTextJDialog.jm_main_1 <- function(args) {
        EventQueue.jm_invokeLater_1(local({
            jaclass <- JR.newClass("BasicTextJDialog$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                JR.send(BasicTextJDialog.jnew_3(JFrame.jnew_0(), TRUE, "Test"), "jm_setVisible_1", TRUE)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- NULL
            ARunnable.jinit_0(jself)
            jself
        }))
}



