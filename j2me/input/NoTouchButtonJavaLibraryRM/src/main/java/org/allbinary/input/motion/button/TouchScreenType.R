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
# package org.allbinary.input.motion.button

TouchScreenType.jclass <- JR.newClass("TouchScreenType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
TouchScreenType.jclinitDone <- FALSE
TouchScreenType.jclinit <- function() {
    if (!TouchScreenType.jclinitDone) {
        TouchScreenType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchScreenType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TouchScreenType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    TouchScreenType.jfields(this)
        this$name <- name
    invisible(this)
}
TouchScreenType.jnew_1 <- function(jp1) { this <- JR.newObject(TouchScreenType.jclass); TouchScreenType.jinit_1(this, jp1); this }

TouchScreenType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(TouchScreenType.jclass, "jm_getName_0", TouchScreenType.jvm_getName_0)

TouchScreenType.jvm_toString_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(TouchScreenType.jclass, "jm_toString_0", TouchScreenType.jvm_toString_0)



