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
# package org.allbinary.graphics.j2me.dialog

RotateJDialog.jclass <- JR.newClass("RotateJDialog", function() JDialog.jclass, function() list(),
    list(logUtil = NULL, hashMap = NULL, angleIncrementJTextField = NULL, jButton1 = NULL, jLabel1 = NULL, jLabel2 = NULL, jPanel1 = NULL, totalRotationJTextField = NULL), FALSE)
RotateJDialog.jclinitDone <- FALSE
RotateJDialog.jclinit <- function() {
    if (!RotateJDialog.jclinitDone) {
        RotateJDialog.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RotateJDialog.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RotateJDialog.jinit_2 <- function(this, parent, modal) {
        JDialog.jinit_2(this, parent, modal)
        RotateJDialog.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
RotateJDialog.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RotateJDialog.jclass); RotateJDialog.jinit_2(this, jp1, jp2); this }

RotateJDialog.jvm_initComponents_0 <- function(this) {
        this$angleIncrementJTextField <- JTextField.jnew_0()
        this$jLabel1 <- JLabel.jnew_0()
        this$totalRotationJTextField <- JTextField.jnew_0()
        this$jLabel2 <- JLabel.jnew_0()
        this$jPanel1 <- JPanel.jnew_0()
        this$jButton1 <- JButton.jnew_0()
        JR.send(this, "jm_setDefaultCloseOperation_1", WindowConstants.jstatic_DISPOSE_ON_CLOSE())
        JR.send(this$angleIncrementJTextField, "jm_setText_1", "36")
        JR.send(this$jLabel1, "jm_setText_1", "Angle Increment:")
        JR.send(this$totalRotationJTextField, "jm_setText_1", "360")
        JR.send(this$jLabel2, "jm_setText_1", "Total Angular Rotation:")
        JR.send(this$jButton1, "jm_setText_1", "OK")
        JR.send(this$jButton1, "jm_addActionListener_1", local({
            jaclass <- JR.newClass("RotateJDialog$Anonymous", function() ActionListener.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_actionPerformed_1", function(this, evt) {
                JR.send(this, "jm_jButton1ActionPerformed_1", evt)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            ActionListener.jinit_0(jself)
            jself
        }))
        jPanel1Layout <- GroupLayout.jnew_1(this$jPanel1)
        JR.send(this$jPanel1, "jm_setLayout_1", jPanel1Layout)
        JR.send(jPanel1Layout, "jm_setHorizontalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(jPanel1Layout, "jm_createSequentialGroup_0"), "jm_addGap_3", 62, 62, 62), "jm_addComponent_1", this$jButton1), "jm_addContainerGap_2", 62, Short.jstatic_MAX_VALUE())))
        JR.send(jPanel1Layout, "jm_setVerticalGroup_1", JR.send(JR.send(jPanel1Layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_1", this$jButton1))
        layout <- GroupLayout.jnew_1(JR.send(this, "jm_getContentPane_0"))
        JR.send(JR.send(this, "jm_getContentPane_0"), "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING")), "jm_addComponent_1", this$jLabel1), "jm_addComponent_1", this$jLabel2)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "UNRELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addComponent_5", this$totalRotationJTextField, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), 31, Short.jstatic_MAX_VALUE()), "jm_addComponent_5", this$angleIncrementJTextField, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_PREFERRED_SIZE(), 31, GroupLayout.jstatic_PREFERRED_SIZE())), "jm_addContainerGap_0")), "jm_addComponent_5", this$jPanel1, JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), Short.jstatic_MAX_VALUE()))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_4", this$angleIncrementJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel1)), "jm_addPreferredGap_1", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED")), "jm_addGroup_1", JR.send(JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "BASELINE")), "jm_addComponent_4", this$totalRotationJTextField, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addComponent_1", this$jLabel2)), "jm_addPreferredGap_3", JR.get(LayoutStyle.jstatic_ComponentPlacement(), "RELATED"), 16, Short.jstatic_MAX_VALUE()), "jm_addComponent_4", this$jPanel1, GroupLayout.jstatic_PREFERRED_SIZE(), GroupLayout.jstatic_DEFAULT_SIZE(), GroupLayout.jstatic_PREFERRED_SIZE()), "jm_addContainerGap_0")))
        JR.send(this, "jm_pack_0")
}
JR.defineMethod(RotateJDialog.jclass, "jm_initComponents_0", RotateJDialog.jvm_initComponents_0)

RotateJDialog.jvm_jButton1ActionPerformed_1 <- function(this, evt) {
        jcaught1 <- tryCatch({
            JR.send(this$hashMap, "jm_put_2", Integer.jm_valueOf_1(0), Integer.jm_valueOf_1(JR.send(this$angleIncrementJTextField, "jm_getText_0")))
            JR.send(this$hashMap, "jm_put_2", Integer.jm_valueOf_1(1), Integer.jm_valueOf_1(JR.send(this$totalRotationJTextField, "jm_getText_0")))
            JR.send((JR.send(this, "jm_getParent_0")), "jm_onHashMap_1", this$hashMap)
            JR.send(this, "jm_setVisible_1", FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "EXCEPTION"), this, "jButton1ActionPerformed")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RotateJDialog.jclass, "jm_jButton1ActionPerformed_1", RotateJDialog.jvm_jButton1ActionPerformed_1)

RotateJDialog.jm_main_1 <- function(args) {
        EventQueue.jm_invokeLater_1(local({
            jaclass <- JR.newClass("RotateJDialog$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                dialog <- RotateJDialog.jnew_2(JFrame.jnew_0(), TRUE)
                JR.send(dialog, "jm_addWindowListener_1", local({
                    jaclass <- JR.newClass("RotateJDialog$Anonymous", function() WindowAdapter.jclass, function() list(), list(), FALSE)
                    JR.defineMethod(jaclass, "jm_windowClosing_1", function(this, e) {
                        System.jm_exit_1(0)

            })
                    jself <- JR.newObject(jaclass)
                    jself$.jouter <- this
                    WindowAdapter.jinit_0(jself)
                    jself
                }))
                JR.send(dialog, "jm_setVisible_1", TRUE)
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- NULL
            ARunnable.jinit_0(jself)
            jself
        }))
}



