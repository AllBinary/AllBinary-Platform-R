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
# package org.allbinary.input.automation.module.generic.constraints

NoImageComparatorConstraints.jclass <- JR.newClass("NoImageComparatorConstraints", function() ImageComparatorConstraints.jclass, function() list(),
    list(), FALSE)
NoImageComparatorConstraints.jclinitDone <- FALSE
NoImageComparatorConstraints.jclinit <- function() {
    if (!NoImageComparatorConstraints.jclinitDone) {
        NoImageComparatorConstraints.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoImageComparatorConstraints.jfields <- function(this) {
    invisible(NULL)
}

NoImageComparatorConstraints.jinit_0 <- function(this) {
        ImageComparatorConstraints.jinit_1(this, 1)
        NoImageComparatorConstraints.jfields(this)
        JR.send(this, "jm_setMaxNonMatchingPixelDeltas_1", Integer.jstatic_MAX_VALUE())
    invisible(this)
}
NoImageComparatorConstraints.jnew_0 <- function() { this <- JR.newObject(NoImageComparatorConstraints.jclass); NoImageComparatorConstraints.jinit_0(this); this }

NoImageComparatorConstraints.jvm_isColorAllowed_3 <- function(this, frame, point, color) {
        return(TRUE)
}
JR.defineMethod(NoImageComparatorConstraints.jclass, "jm_isColorAllowed_3", NoImageComparatorConstraints.jvm_isColorAllowed_3)

NoImageComparatorConstraints.jvm_isImageValid_1 <- function(this, bufferedImage) {
        return(TRUE)
}
JR.defineMethod(NoImageComparatorConstraints.jclass, "jm_isImageValid_1", NoImageComparatorConstraints.jvm_isImageValid_1)



