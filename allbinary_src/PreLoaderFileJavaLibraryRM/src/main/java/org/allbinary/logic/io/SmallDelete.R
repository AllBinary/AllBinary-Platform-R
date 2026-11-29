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
# package org.allbinary.logic.io

SmallDelete.jclass <- JR.newClass("SmallDelete", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, fileName = NULL, string = NULL), FALSE)
SmallDelete.jclinitDone <- FALSE
SmallDelete.jclinit <- function() {
    if (!SmallDelete.jclinitDone) {
        SmallDelete.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SmallDelete.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SmallDelete.jinit_1 <- function(this, fileName) {
    JObject.jinit_0(this)
    SmallDelete.jfields(this)
        this$fileName <- fileName
        this$string <- JR.send(AbFileSystem.jm_getInstance_0(), "jm_readAsString_1", fileName)
    invisible(this)
}
SmallDelete.jnew_1 <- function(jp1) { this <- JR.newObject(SmallDelete.jclass); SmallDelete.jinit_1(this, jp1); this }

SmallDelete.jvm_deleteAtStart_2 <- function(this, start, end) {
        jcaught1 <- tryCatch({
            beginIndex <- 0
            endIndex <- 0
            beginIndex <- JR.indexOf(this$string, start)
            endIndex <- JR.indexOf(this$string, end)
            if (endIndex > beginIndex && beginIndex >= 0 && endIndex >= 0 && beginIndex < 10 && endIndex < 525) {
                text <- JR.substring(this$string, endIndex, JR.length(this$string))
                idFile <- FileOutputStream.jnew_1(this$fileName)
                idOutData <- DataOutputStream.jnew_1(idFile)
                JR.send(idOutData, "jm_writeBytes_1", text)
                return(TRUE)
            }
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "deleteAtStart", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SmallDelete.jclass, "jm_deleteAtStart_2", SmallDelete.jvm_deleteAtStart_2)

SmallDelete.jvm_deleteBetween_3 <- function(this, start, end, newText) {
        jcaught1 <- tryCatch({
            beginIndex <- 0
            endIndex <- 0
            beginIndex <- JR.indexOf(this$string, start)
            endIndex <- JR.indexOf(this$string, end)
            if (endIndex > beginIndex && beginIndex >= 0 && endIndex >= 0 && beginIndex < 50 && endIndex < 425) {
                newStart <- JR.substring(this$string, 0, beginIndex)
                text <- JR.substring(this$string, JR.i32(endIndex + JR.length(end)), JR.length(this$string))
                idFile <- FileOutputStream.jnew_1(this$fileName)
                idOutData <- DataOutputStream.jnew_1(idFile)
                JR.send(idOutData, "jm_writeBytes_1", JR.concat(JR.str(JR.concat(JR.str(newStart), JR.str(newText))), JR.str(text)))
                return(TRUE)
            }
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "deleteAtStart", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SmallDelete.jclass, "jm_deleteBetween_3", SmallDelete.jvm_deleteBetween_3)



