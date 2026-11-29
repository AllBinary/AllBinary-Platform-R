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

SmallInsert.jclass <- JR.newClass("SmallInsert", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, fileName = NULL, string = NULL), FALSE)
SmallInsert.jclinitDone <- FALSE
SmallInsert.jclinit <- function() {
    if (!SmallInsert.jclinitDone) {
        SmallInsert.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SmallInsert.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SmallInsert.jinit_1 <- function(this, fileName) {
    JObject.jinit_0(this)
    SmallInsert.jfields(this)
        this$fileName <- fileName
        this$string <- JR.send(AbFileSystem.jm_getInstance_0(), "jm_readAsString_1", fileName)
    invisible(this)
}
SmallInsert.jnew_1 <- function(jp1) { this <- JR.newObject(SmallInsert.jclass); SmallInsert.jinit_1(this, jp1); this }

SmallInsert.jvm_atBeginning_1 <- function(this, text) {
        jcaught1 <- tryCatch({
            idFile <- FileOutputStream.jnew_1(this$fileName)
            idOutData <- DataOutputStream.jnew_1(idFile)
            JR.send(idOutData, "jm_writeBytes_1", JR.concat(JR.str(text), JR.str(this$string)))
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insertAtBeginning", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SmallInsert.jclass, "jm_atBeginning_1", SmallInsert.jvm_atBeginning_1)

SmallInsert.jvm_after_2 <- function(this, text, after) {
        jcaught1 <- tryCatch({
            index <- JR.indexOf(this$string, after)
            if (index < 0) {
                JR.println(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("No such start: ", JR.str(after))), " in: ")), JR.str(this$string))))
                return(FALSE)
            }
            index <- JR.i32(index + JR.length(after))
            start <- JR.substring(this$string, 0, index)
            end <- JR.substring(this$string, JR.i32(index + 1), JR.length(this$string))
            idFile <- FileOutputStream.jnew_1(this$fileName)
            idOutData <- DataOutputStream.jnew_1(idFile)
            JR.send(idOutData, "jm_writeBytes_1", JR.concat(JR.str(JR.concat(JR.str(start), JR.str(text))), JR.str(end)))
            JR.send(idOutData, "jm_close_0")
            JR.send(idFile, "jm_close_0")
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "after", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SmallInsert.jclass, "jm_after_2", SmallInsert.jvm_after_2)

SmallInsert.jvm_atEnd_1 <- function(this, text) {
        jcaught1 <- tryCatch({
            idFile <- FileOutputStream.jnew_1(this$fileName)
            idOutData <- DataOutputStream.jnew_1(idFile)
            JR.send(idOutData, "jm_writeBytes_1", JR.concat(JR.str(this$string), JR.str(text)))
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insertAtEnd", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SmallInsert.jclass, "jm_atEnd_1", SmallInsert.jvm_atEnd_1)



