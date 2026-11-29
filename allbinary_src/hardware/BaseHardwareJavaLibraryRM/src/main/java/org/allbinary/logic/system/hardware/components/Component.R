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
# package org.allbinary.logic.system.hardware.components

Component.jclass <- JR.newClass("Component", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
Component.jclinitDone <- FALSE
Component.jclinit <- function() {
    if (!Component.jclinitDone) {
        Component.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Component.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Component.jinit_1 <- function(this, componentName) {
    JObject.jinit_0(this)
    Component.jfields(this)
        this$name <- componentName
    invisible(this)
}
Component.jnew_1 <- function(jp1) { this <- JR.newObject(Component.jclass); Component.jinit_1(this, jp1); this }

Component.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(Component.jclass, "jm_toString_0", Component.jvm_toString_0)



