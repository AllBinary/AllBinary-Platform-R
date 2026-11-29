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
# package org.allbinary.logic.communication.log

ForcedLogUtil.jclass <- JR.newClass("ForcedLogUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ForcedLogUtil.jclinitDone <- FALSE
ForcedLogUtil.jclinit <- function() {
    if (!ForcedLogUtil.jclinitDone) {
        ForcedLogUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ForcedLogUtil.jfields <- function(this) {
    invisible(NULL)
}
ForcedLogUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ForcedLogUtil.jfields(this)
    invisible(this)
}
ForcedLogUtil.jnew_0 <- function() { this <- JR.newObject(ForcedLogUtil.jclass); ForcedLogUtil.jinit_0(this); this }

ForcedLogUtil.jm_log_2 <- function(message, anyType) {
        jcaught1 <- tryCatch({
            JR.throw(Exception.jnew_1(message))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_putOE_4(JR.get(CommonStrings.jm_getInstance_0(), "EXCEPTION"), anyType, "log", e)
            } else JR.throw(jcaught1)
        }
}



