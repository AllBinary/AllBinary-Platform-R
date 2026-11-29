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

FullScreenUtil.jclass <- JR.newClass("FullScreenUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
FullScreenUtil.jcell_instance <- NULL
FullScreenUtil.jclinitDone <- FALSE
FullScreenUtil.jclinit <- function() {
    if (!FullScreenUtil.jclinitDone) {
        FullScreenUtil.jclinitDone <<- TRUE
        FullScreenUtil.jcell_instance <<- FullScreenUtil.jnew_0()
    }
    invisible(NULL)
}
FullScreenUtil.jstatic_instance <- function() { FullScreenUtil.jclinit(); FullScreenUtil.jcell_instance }
FullScreenUtil.jsetstatic_instance <- function(jvalue) { FullScreenUtil.jclinit(); FullScreenUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FullScreenUtil.jfields <- function(this) {
    invisible(NULL)
}
FullScreenUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FullScreenUtil.jfields(this)
    invisible(this)
}
FullScreenUtil.jnew_0 <- function() { this <- JR.newObject(FullScreenUtil.jclass); FullScreenUtil.jinit_0(this); this }

FullScreenUtil.jm_getInstance_0 <- function() {
        return(FullScreenUtil.jstatic_instance())
}

FullScreenUtil.jvm_initOnRun_2 <- function(this, fullScreenInterface, commandListener) {
        JR.send((fullScreenInterface), "jm_waitOnNotify_1", 0)
        if (!is.null(commandListener)) {
            JR.send(this, "jm_init_1", fullScreenInterface)
        }
}
JR.defineMethod(FullScreenUtil.jclass, "jm_initOnRun_2", FullScreenUtil.jvm_initOnRun_2)

FullScreenUtil.jvm_init_1 <- function(this, fullScreenInterface) {
        mainFeatureFactory <- MainFeatureFactory.jm_getInstance_0()
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(mainFeatureFactory, "FULL_SCREEN"))) {
            JR.send(fullScreenInterface, "jm_setFullScreenMode_1", TRUE)
        } else {
            JR.send(fullScreenInterface, "jm_setFullScreenMode_1", FALSE)
        }
}
JR.defineMethod(FullScreenUtil.jclass, "jm_init_1", FullScreenUtil.jvm_init_1)

FullScreenUtil.jvm_isScreenChange_1 <- function(this, isFullScreen) {
        mainFeatureFactory <- MainFeatureFactory.jm_getInstance_0()
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(mainFeatureFactory, "FULL_SCREEN")) != isFullScreen) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(FullScreenUtil.jclass, "jm_isScreenChange_1", FullScreenUtil.jvm_isScreenChange_1)

FullScreenUtil.jvm_isScreenChangeCanvas_1 <- function(this, fullScreenInterface) {
        return(JR.send(this, "jm_isScreenChange_1", JR.send(fullScreenInterface, "jm_isFullScreenMode_0")))
}
JR.defineMethod(FullScreenUtil.jclass, "jm_isScreenChangeCanvas_1", FullScreenUtil.jvm_isScreenChangeCanvas_1)



