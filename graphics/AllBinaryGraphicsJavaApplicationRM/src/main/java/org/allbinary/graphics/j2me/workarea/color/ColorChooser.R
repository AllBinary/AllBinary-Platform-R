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
# package org.allbinary.graphics.j2me.workarea.color

ColorChooser.jclass <- JR.newClass("ColorChooser", function() JPanel.jclass, function() list(),
    list(jColorChooser1 = NULL), FALSE)
ColorChooser.jclinitDone <- FALSE
ColorChooser.jclinit <- function() {
    if (!ColorChooser.jclinitDone) {
        ColorChooser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorChooser.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ColorChooser.jinit_0 <- function(this) {
    JPanel.jinit_0(this)
    ColorChooser.jfields(this)
        JR.send(this, "jm_initComponents_0")
    invisible(this)
}
ColorChooser.jnew_0 <- function() { this <- JR.newObject(ColorChooser.jclass); ColorChooser.jinit_0(this); this }

ColorChooser.jvm_initComponents_0 <- function(this) {
        this$jColorChooser1 <- JColorChooser.jnew_0()
        JR.send(this, "jm_setLayout_1", BorderLayout.jnew_0())
        JR.send(this, "jm_add_2", this$jColorChooser1, BorderLayout.jstatic_CENTER())
}
JR.defineMethod(ColorChooser.jclass, "jm_initComponents_0", ColorChooser.jvm_initComponents_0)



