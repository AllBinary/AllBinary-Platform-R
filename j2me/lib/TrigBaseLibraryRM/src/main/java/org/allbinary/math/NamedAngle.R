# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.math

NamedAngle.jclass <- JR.newClass("NamedAngle", function() Angle.jclass, function() list(),
    list(name = NULL), FALSE)
NamedAngle.jclinitDone <- FALSE
NamedAngle.jclinit <- function() {
    if (!NamedAngle.jclinitDone) {
        NamedAngle.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NamedAngle.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

NamedAngle.jinit_2 <- function(this, angle, name) {
        Angle.jinit_1(this, angle)
        NamedAngle.jfields(this)
        this$name <- name
    invisible(this)
}
NamedAngle.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(NamedAngle.jclass); NamedAngle.jinit_2(this, jp1, jp2); this }



