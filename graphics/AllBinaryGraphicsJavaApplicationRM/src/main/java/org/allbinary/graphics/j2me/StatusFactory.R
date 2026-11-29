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
# package org.allbinary.graphics.j2me

StatusFactory.jclass <- JR.newClass("StatusFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, SETSTATUS = NULL, STATUS_LABEL = NULL), FALSE)
StatusFactory.jcell_instance <- NULL
StatusFactory.jclinitDone <- FALSE
StatusFactory.jclinit <- function() {
    if (!StatusFactory.jclinitDone) {
        StatusFactory.jclinitDone <<- TRUE
        StatusFactory.jcell_instance <<- StatusFactory.jnew_0()
    }
    invisible(NULL)
}
StatusFactory.jstatic_instance <- function() { StatusFactory.jclinit(); StatusFactory.jcell_instance }
StatusFactory.jsetstatic_instance <- function(jvalue) { StatusFactory.jclinit(); StatusFactory.jcell_instance <<- jvalue; invisible(jvalue) }

StatusFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$SETSTATUS <- "setStatus"
    this$STATUS_LABEL <- "Status: "
    invisible(NULL)
}
StatusFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StatusFactory.jfields(this)
    invisible(this)
}
StatusFactory.jnew_0 <- function() { this <- JR.newObject(StatusFactory.jclass); StatusFactory.jinit_0(this); this }

StatusFactory.jm_getInstance_0 <- function() {
        return(StatusFactory.jstatic_instance())
}

StatusFactory.jvm_setStatusNoLog_1 <- function(this, status) {
        JR.send(MyFrame.jstatic_statusJLabel(), "jm_setText_1", status)
}
JR.defineMethod(StatusFactory.jclass, "jm_setStatusNoLog_1", StatusFactory.jvm_setStatusNoLog_1)

StatusFactory.jvm_setStatus_1 <- function(this, status) {
        JR.send(this, "jm_setStatusNoLog_1", status)
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$STATUS_LABEL), JR.str(status)), this, this$SETSTATUS)
}
JR.defineMethod(StatusFactory.jclass, "jm_setStatus_1", StatusFactory.jvm_setStatus_1)



