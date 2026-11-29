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
# package org.allbinary.canvas

SpecialMessageUtil.jclass <- JR.newClass("SpecialMessageUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
SpecialMessageUtil.jcell_SINGLETON <- NULL
SpecialMessageUtil.jclinitDone <- FALSE
SpecialMessageUtil.jclinit <- function() {
    if (!SpecialMessageUtil.jclinitDone) {
        SpecialMessageUtil.jclinitDone <<- TRUE
        SpecialMessageUtil.jcell_SINGLETON <<- SpecialMessageUtil.jnew_0()
    }
    invisible(NULL)
}
SpecialMessageUtil.jstatic_SINGLETON <- function() { SpecialMessageUtil.jclinit(); SpecialMessageUtil.jcell_SINGLETON }
SpecialMessageUtil.jsetstatic_SINGLETON <- function(jvalue) { SpecialMessageUtil.jclinit(); SpecialMessageUtil.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

SpecialMessageUtil.jfields <- function(this) {
    invisible(NULL)
}
SpecialMessageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpecialMessageUtil.jfields(this)
    invisible(this)
}
SpecialMessageUtil.jnew_0 <- function() { this <- JR.newObject(SpecialMessageUtil.jclass); SpecialMessageUtil.jinit_0(this); this }

SpecialMessageUtil.jm_getInstance_0 <- function() {
        return(SpecialMessageUtil.jstatic_SINGLETON())
}

SpecialMessageUtil.jvm_get_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", Memory.jm_getInfo_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(GameStatisticsFactory.jm_getInstance_0()))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", " Option: ")
        if (JR.send(Features.jm_getInstance_0(), "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL_AUTO_SELECT"))) {
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL_AUTO_SELECT"), "jm_getName_0"))
        } else {
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL_MINIMUM"), "jm_getName_0"))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(SpecialMessageUtil.jclass, "jm_get_0", SpecialMessageUtil.jvm_get_0)



