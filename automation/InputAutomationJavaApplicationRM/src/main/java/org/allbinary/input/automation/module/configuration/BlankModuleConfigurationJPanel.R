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
# package org.allbinary.input.automation.module.configuration

BlankModuleConfigurationJPanel.jclass <- JR.newClass("BlankModuleConfigurationJPanel", function() JPanel.jclass, function() list(),
    list(jLabel1 = NULL), FALSE)
BlankModuleConfigurationJPanel.jclinitDone <- FALSE
BlankModuleConfigurationJPanel.jclinit <- function() {
    if (!BlankModuleConfigurationJPanel.jclinitDone) {
        BlankModuleConfigurationJPanel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BlankModuleConfigurationJPanel.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BlankModuleConfigurationJPanel.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    BlankModuleConfigurationJPanel.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
BlankModuleConfigurationJPanel.jnew_0 <- function() { this <- JR.newObject(BlankModuleConfigurationJPanel.jclass); BlankModuleConfigurationJPanel.jinit_0(this); this }

BlankModuleConfigurationJPanel.jvm_initComponents_0 <- function(this) {
        this$jLabel1 <- JLabel.jnew_0()
        JR.send(this$jLabel1, "jm_setText_1", "No Configuration Available")
        layout <- GroupLayout.jnew_1(this)
        JR.send(this, "jm_setLayout_1", layout)
        JR.send(layout, "jm_setHorizontalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_2", JR.get(GroupLayout.jstatic_Alignment(), "TRAILING"), JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_2", 231, Short.jstatic_MAX_VALUE()), "jm_addComponent_1", this$jLabel1), "jm_addGap_3", 225, 225, 225)))
        JR.send(layout, "jm_setVerticalGroup_1", JR.send(JR.send(layout, "jm_createParallelGroup_1", JR.get(GroupLayout.jstatic_Alignment(), "LEADING")), "jm_addGroup_1", JR.send(JR.send(JR.send(JR.send(layout, "jm_createSequentialGroup_0"), "jm_addContainerGap_0"), "jm_addComponent_1", this$jLabel1), "jm_addContainerGap_2", 362, Short.jstatic_MAX_VALUE())))
}
JR.defineMethod(BlankModuleConfigurationJPanel.jclass, "jm_initComponents_0", BlankModuleConfigurationJPanel.jvm_initComponents_0)



