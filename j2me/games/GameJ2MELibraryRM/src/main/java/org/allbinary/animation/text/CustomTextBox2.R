# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.text

CustomTextBox2.jclass <- JR.newClass("CustomTextBox2", function() CustomTextBox.jclass, function() list(),
    list(), FALSE)
CustomTextBox2.jclinitDone <- FALSE
CustomTextBox2.jclinit <- function() {
    if (!CustomTextBox2.jclinitDone) {
        CustomTextBox2.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTextBox2.jfields <- function(this) {
    invisible(NULL)
}

CustomTextBox2.jinit_8 <- function(this, cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor) {
        CustomTextBox.jinit_8(this, cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor)
        CustomTextBox2.jfields(this)
        JR.send(JR.send(this, "jm_getTextFieldItem_0"), "jm_setFocus_1", TRUE)
    invisible(this)
}
CustomTextBox2.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(CustomTextBox2.jclass); CustomTextBox2.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }



