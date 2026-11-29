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
# package org.allbinary.graphics.opengles.renderer

EmulatorCustomRenderer.jclass <- JR.newClass("EmulatorCustomRenderer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, renderStrings = NULL), FALSE)
EmulatorCustomRenderer.jclinitDone <- FALSE
EmulatorCustomRenderer.jclinit <- function() {
    if (!EmulatorCustomRenderer.jclinitDone) {
        EmulatorCustomRenderer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EmulatorCustomRenderer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$renderStrings <- RendererStrings.jm_getInstance_0()
    invisible(NULL)
}
EmulatorCustomRenderer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EmulatorCustomRenderer.jfields(this)
    invisible(this)
}
EmulatorCustomRenderer.jnew_0 <- function() { this <- JR.newObject(EmulatorCustomRenderer.jclass); EmulatorCustomRenderer.jinit_0(this); this }

EmulatorCustomRenderer.jvm_onSurfaceCreated_2 <- function(this, gl, eglConfig) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$renderStrings, "ON_SURFACE_CREATED"))
        initEmulatorFactory <- InitEmulatorFactory.jm_getInstance_0()
        if (!JR.send(initEmulatorFactory, "jm_isInitEmulator_0")) {
            jcaught1 <- tryCatch({
                WAIT_FOR_EMULATOR <- "Waiting on Emulator Initialization"
                while (!JR.send(initEmulatorFactory, "jm_isInitEmulator_0")) {
                    PreLogUtil.jm_put_3(WAIT_FOR_EMULATOR, this, JR.get(this$renderStrings, "ON_SURFACE_CREATED"))
                    Thread.jm_sleep_1(180)
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$renderStrings, "ON_SURFACE_CREATED"), e)
                } else JR.throw(jcaught1)
            }
        }
}
JR.defineMethod(EmulatorCustomRenderer.jclass, "jm_onSurfaceCreated_2", EmulatorCustomRenderer.jvm_onSurfaceCreated_2)



