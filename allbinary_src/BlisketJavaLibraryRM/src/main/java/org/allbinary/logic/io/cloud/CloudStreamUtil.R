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

CloudStreamUtil.jclass <- JR.newClass("CloudStreamUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CloudStreamUtil.jcell_instance <- NULL
CloudStreamUtil.jclinitDone <- FALSE
CloudStreamUtil.jclinit <- function() {
    if (!CloudStreamUtil.jclinitDone) {
        CloudStreamUtil.jclinitDone <<- TRUE
        CloudStreamUtil.jcell_instance <<- CloudStreamUtil.jnew_0()
    }
    invisible(NULL)
}
CloudStreamUtil.jstatic_instance <- function() { CloudStreamUtil.jclinit(); CloudStreamUtil.jcell_instance }
CloudStreamUtil.jsetstatic_instance <- function(jvalue) { CloudStreamUtil.jclinit(); CloudStreamUtil.jcell_instance <<- jvalue; invisible(jvalue) }

CloudStreamUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
CloudStreamUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CloudStreamUtil.jfields(this)
    invisible(this)
}
CloudStreamUtil.jnew_0 <- function() { this <- JR.newObject(CloudStreamUtil.jclass); CloudStreamUtil.jinit_0(this); this }

CloudStreamUtil.jm_getInstance_0 <- function() {
        return(CloudStreamUtil.jstatic_instance())
}

CloudStreamUtil.jvm_getFile_1 <- function(this, file) {
        inputStream <- AbFileInputStream.jm_createFromAbFile_1(file)
        available <- JR.send(inputStream, "jm_available_0")
        if (available > 0) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Cloud File Bytes: ", JR.str(available)), this, "processRequest()")
            }
        }
        return(inputStream)
}
JR.defineMethod(CloudStreamUtil.jclass, "jm_getFile_1", CloudStreamUtil.jvm_getFile_1)

CloudStreamUtil.jvm_getFileAnyWhere_1 <- function(this, file) {
        inputStream <- AbFileLocalInputStream.jnew_1(file)
        available <- JR.send(inputStream, "jm_available_0")
        if (available > 0) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Local File Bytes: ", JR.str(available)), this, "processRequest()")
            }
        } else {
            inputStream <- AbFileInputStream.jm_createFromAbFile_1(file)
            available <- JR.send(inputStream, "jm_available_0")
            if (available > 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Cloud File Bytes: ", JR.str(available)), this, "processRequest()")
                }
            }
        }
        return(inputStream)
}
JR.defineMethod(CloudStreamUtil.jclass, "jm_getFileAnyWhere_1", CloudStreamUtil.jvm_getFileAnyWhere_1)

CloudStreamUtil.jvm_getFileLocal_1 <- function(this, file) {
        inputStream <- AbFileLocalInputStream.jnew_1(file)
        available <- JR.send(inputStream, "jm_available_0")
        if (available > 0) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Local File Bytes: ", JR.str(available)), this, "processRequest()")
            }
        }
        return(inputStream)
}
JR.defineMethod(CloudStreamUtil.jclass, "jm_getFileLocal_1", CloudStreamUtil.jvm_getFileLocal_1)



