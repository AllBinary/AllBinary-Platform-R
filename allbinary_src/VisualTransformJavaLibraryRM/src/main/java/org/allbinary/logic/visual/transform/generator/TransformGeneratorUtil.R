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
# package org.allbinary.logic.visual.transform.generator

TransformGeneratorUtil.jclass <- JR.newClass("TransformGeneratorUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformGeneratorUtil.jcell_instance <- NULL
TransformGeneratorUtil.jclinitDone <- FALSE
TransformGeneratorUtil.jclinit <- function() {
    if (!TransformGeneratorUtil.jclinitDone) {
        TransformGeneratorUtil.jclinitDone <<- TRUE
        TransformGeneratorUtil.jcell_instance <<- TransformGeneratorUtil.jnew_0()
    }
    invisible(NULL)
}
TransformGeneratorUtil.jstatic_instance <- function() { TransformGeneratorUtil.jclinit(); TransformGeneratorUtil.jcell_instance }
TransformGeneratorUtil.jsetstatic_instance <- function(jvalue) { TransformGeneratorUtil.jclinit(); TransformGeneratorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TransformGeneratorUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformGeneratorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformGeneratorUtil.jfields(this)
    invisible(this)
}
TransformGeneratorUtil.jnew_0 <- function() { this <- JR.newObject(TransformGeneratorUtil.jclass); TransformGeneratorUtil.jinit_0(this); this }

TransformGeneratorUtil.jm_getInstance_0 <- function() {
        return(TransformGeneratorUtil.jstatic_instance())
}

TransformGeneratorUtil.jvm_generate_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(TransformGeneratorUtil.jclass, "jm_generate_3", TransformGeneratorUtil.jvm_generate_3)



