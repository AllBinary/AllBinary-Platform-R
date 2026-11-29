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
# package org.allbinary.graphics.j2me.workarea.properties

PropertiesJPanel.jclass <- JR.newClass("PropertiesJPanel", function() JPanel.jclass, function() list(),
    list(rotateJButton = NULL, copyVerticalJButton = NULL, leftJButton = NULL, rotateJPanel = NULL, angleJTextField = NULL, workAreaPropertiesJPanel = NULL, modifierJPanel = NULL, upJButton = NULL, jPanel8 = NULL, downJButton = NULL, jPanel7 = NULL, rightJButton = NULL, copyHorizontalJButton = NULL), FALSE)
PropertiesJPanel.jclinitDone <- FALSE
PropertiesJPanel.jclinit <- function() {
    if (!PropertiesJPanel.jclinitDone) {
        PropertiesJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PropertiesJPanel.jfields <- function(this) {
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

PropertiesJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    PropertiesJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
PropertiesJPanel.jnew_0 <- function() { this <- JR.newObject(PropertiesJPanel.jclass); PropertiesJPanel.jinit_0(this); this }

PropertiesJPanel.jvm_set_1 <- function(this, panel) {
        JR.send(this$workAreaPropertiesJPanel, "jm_add_1", panel)
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(PropertiesJPanel.jclass, "jm_set_1", PropertiesJPanel.jvm_set_1)

PropertiesJPanel.jvm_initComponents_0 <- function(this) {
        this$workAreaPropertiesJPanel <- JPanel.jnew_0()
        this$modifierJPanel <- JPanel.jnew_0()
        this$copyVerticalJButton <- JButton.jnew_0()
        this$copyHorizontalJButton <- JButton.jnew_0()
        this$rotateJPanel <- JPanel.jnew_0()
        this$rotateJButton <- JButton.jnew_0()
        this$angleJTextField <- JTextField.jnew_0()
        this$jPanel7 <- JPanel.jnew_0()
        this$upJButton <- JButton.jnew_0()
        this$downJButton <- JButton.jnew_0()
        this$jPanel8 <- JPanel.jnew_0()
        this$leftJButton <- JButton.jnew_0()
        this$rightJButton <- JButton.jnew_0()
        JR.send(this, "jm_setLayout_1", GridLayout.jnew_2(2, 1))
        JR.send(this$workAreaPropertiesJPanel, "jm_setLayout_1", GridLayout.jnew_0())
        JR.send(this, "jm_add_1", this$workAreaPropertiesJPanel)
        JR.send(this$modifierJPanel, "jm_setLayout_1", GridLayout.jnew_2(6, 0))
        JR.send(this$copyVerticalJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$copyVerticalJButton, "jm_setText_1", "Copy Vertical")
        JR.send(this$modifierJPanel, "jm_add_1", this$copyVerticalJButton)
        JR.send(this$copyHorizontalJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$copyHorizontalJButton, "jm_setText_1", "Copy Horizontal")
        JR.send(this$modifierJPanel, "jm_add_1", this$copyHorizontalJButton)
        JR.send(this$rotateJPanel, "jm_setLayout_1", GridLayout.jnew_2(1, 2))
        JR.send(this$rotateJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$rotateJButton, "jm_setText_1", "Rotate")
        JR.send(this$rotateJPanel, "jm_add_1", this$rotateJButton)
        JR.send(this$angleJTextField, "jm_setText_1", "Angle")
        JR.send(this$rotateJPanel, "jm_add_1", this$angleJTextField)
        JR.send(this$modifierJPanel, "jm_add_1", this$rotateJPanel)
        JR.send(this$jPanel7, "jm_setLayout_1", GridLayout.jnew_2(1, 2))
        JR.send(this$upJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$upJButton, "jm_setText_1", "Up")
        JR.send(this$jPanel7, "jm_add_1", this$upJButton)
        JR.send(this$downJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$downJButton, "jm_setText_1", "Down")
        JR.send(this$jPanel7, "jm_add_1", this$downJButton)
        JR.send(this$modifierJPanel, "jm_add_1", this$jPanel7)
        JR.send(this$jPanel8, "jm_setLayout_1", GridLayout.jnew_2(1, 2))
        JR.send(this$leftJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$leftJButton, "jm_setText_1", "Left")
        JR.send(this$jPanel8, "jm_add_1", this$leftJButton)
        JR.send(this$rightJButton, "jm_setFont_1", Font.jnew_3("Dialog", 0, 10))
        JR.send(this$rightJButton, "jm_setText_1", "Right")
        JR.send(this$jPanel8, "jm_add_1", this$rightJButton)
        JR.send(this$modifierJPanel, "jm_add_1", this$jPanel8)
        JR.send(this, "jm_add_1", this$modifierJPanel)
}
JR.defineMethod(PropertiesJPanel.jclass, "jm_initComponents_0", PropertiesJPanel.jvm_initComponents_0)



