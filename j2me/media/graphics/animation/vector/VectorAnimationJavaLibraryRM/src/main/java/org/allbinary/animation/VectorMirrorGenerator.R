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
# package org.allbinary.animation

VectorMirrorGenerator.jclass <- JR.newClass("VectorMirrorGenerator", function() JObject.jclass, function() list(),
    list(logUtil = NULL, vectorAnimationUtil = NULL), FALSE)
VectorMirrorGenerator.jcell_instance <- NULL
VectorMirrorGenerator.jclinitDone <- FALSE
VectorMirrorGenerator.jclinit <- function() {
    if (!VectorMirrorGenerator.jclinitDone) {
        VectorMirrorGenerator.jclinitDone <<- TRUE
        VectorMirrorGenerator.jcell_instance <<- VectorMirrorGenerator.jnew_0()
    }
    invisible(NULL)
}
VectorMirrorGenerator.jstatic_instance <- function() { VectorMirrorGenerator.jclinit(); VectorMirrorGenerator.jcell_instance }
VectorMirrorGenerator.jsetstatic_instance <- function(jvalue) { VectorMirrorGenerator.jclinit(); VectorMirrorGenerator.jcell_instance <<- jvalue; invisible(jvalue) }

VectorMirrorGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$vectorAnimationUtil <- VectorAnimationUtil.jm_getInstance_0()
    invisible(NULL)
}

VectorMirrorGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VectorMirrorGenerator.jfields(this)
    invisible(this)
}
VectorMirrorGenerator.jnew_0 <- function() { this <- JR.newObject(VectorMirrorGenerator.jclass); VectorMirrorGenerator.jinit_0(this); this }

VectorMirrorGenerator.jm_getInstance_0 <- function() {
        return(VectorMirrorGenerator.jstatic_instance())
}

VectorMirrorGenerator.jvm_getInstance_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(VectorMirrorGenerator.jclass, "jm_getInstance_2", VectorMirrorGenerator.jvm_getInstance_2)



