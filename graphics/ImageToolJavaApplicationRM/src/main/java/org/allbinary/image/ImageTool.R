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

ImageTool.jclass <- JR.newClass("ImageTool", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ImageTool.jclinitDone <- FALSE
ImageTool.jclinit <- function() {
    if (!ImageTool.jclinitDone) {
        ImageTool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageTool.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageTool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageTool.jfields(this)
    invisible(this)
}
ImageTool.jnew_0 <- function() { this <- JR.newObject(ImageTool.jclass); ImageTool.jinit_0(this); this }

ImageTool.jm_main_1 <- function(args) {
        EventQueue.jm_invokeLater_1(local({
            jaclass <- JR.newClass("ImageTool$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_run_0", function(this) {
                logUtil <- LogUtil.jm_getInstance_0()
                commonStrings <- CommonStrings.jm_getInstance_0()
                jcaught1 <- tryCatch({
                    JR.send(logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "RUN"))
                    JR.send(ImageToolJFrame.jnew_0(), "jm_setVisible_1", TRUE)
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
                    } else JR.throw(jcaught1)
                }
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- NULL
            ARunnable.jinit_0(jself)
            jself
        }))
}



