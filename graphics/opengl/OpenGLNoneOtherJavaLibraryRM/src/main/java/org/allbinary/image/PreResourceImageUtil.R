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
# package org.allbinary.image

PreResourceImageUtil.jclass <- JR.newClass("PreResourceImageUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PreResourceImageUtil.jcell_instance <- NULL
PreResourceImageUtil.jclinitDone <- FALSE
PreResourceImageUtil.jclinit <- function() {
    if (!PreResourceImageUtil.jclinitDone) {
        PreResourceImageUtil.jclinitDone <<- TRUE
        PreResourceImageUtil.jcell_instance <<- PreResourceImageUtil.jnew_0()
    }
    invisible(NULL)
}
PreResourceImageUtil.jstatic_instance <- function() { PreResourceImageUtil.jclinit(); PreResourceImageUtil.jcell_instance }
PreResourceImageUtil.jsetstatic_instance <- function(jvalue) { PreResourceImageUtil.jclinit(); PreResourceImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PreResourceImageUtil.jfields <- function(this) {
    invisible(NULL)
}
PreResourceImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PreResourceImageUtil.jfields(this)
    invisible(this)
}
PreResourceImageUtil.jnew_0 <- function() { this <- JR.newObject(PreResourceImageUtil.jclass); PreResourceImageUtil.jinit_0(this); this }

PreResourceImageUtil.jm_getInstance_0 <- function() {
        return(PreResourceImageUtil.jstatic_instance())
}

PreResourceImageUtil.jvm_encapsulate_1 <- function(this, image) {
        return(image)
}
JR.defineMethod(PreResourceImageUtil.jclass, "jm_encapsulate_1", PreResourceImageUtil.jvm_encapsulate_1)

PreResourceImageUtil.jvm_updateGL_2 <- function(this, gl, image) {
}
JR.defineMethod(PreResourceImageUtil.jclass, "jm_updateGL_2", PreResourceImageUtil.jvm_updateGL_2)

PreResourceImageUtil.jvm_update_2 <- function(this, graphics, image) {
}
JR.defineMethod(PreResourceImageUtil.jclass, "jm_update_2", PreResourceImageUtil.jvm_update_2)



