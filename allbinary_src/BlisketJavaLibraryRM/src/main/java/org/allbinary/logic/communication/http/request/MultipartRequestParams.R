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
# package org.allbinary.logic.communication.http.request

MultipartRequestParams.jclass <- JR.newClass("MultipartRequestParams", function() RequestParams.jclass, function() list(),
    list(logUtil = NULL, special = FALSE), FALSE)
MultipartRequestParams.jclinitDone <- FALSE
MultipartRequestParams.jclinit <- function() {
    if (!MultipartRequestParams.jclinitDone) {
        MultipartRequestParams.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipartRequestParams.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$special <- FALSE
    invisible(NULL)
}

MultipartRequestParams.jinit_1 <- function(this, jp1) {
    invisible(this)
}
MultipartRequestParams.jnew_1 <- function(jp1) { this <- JR.newObject(MultipartRequestParams.jclass); MultipartRequestParams.jinit_1(this, jp1); this }

MultipartRequestParams.jvm_setSpecial_0 <- function(this) {
        this$special <- TRUE
}
JR.defineMethod(MultipartRequestParams.jclass, "jm_setSpecial_0", MultipartRequestParams.jvm_setSpecial_0)

MultipartRequestParams.jvm_processMultipartRequest_1 <- function(this, request) {
        jcaught1 <- tryCatch({
            specialRequest <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            multipartRequestList <- JR.send(AbFileUploadFactory.jm_getInstance_0(), "jm_getFileItemStreamList_1", request)
            if (!is.null(multipartRequestList)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("FileItem List Size: ", JR.str(JR.send(multipartRequestList, "jm_size_0"))), this, "processMultipartRequest()")
                }
                fileItemArray <- JR.send(multipartRequestList, "jm_toArray_0")
                size <- JR.alength(fileItemArray)
                {
                    index <- 0
                    while (index < size) {
                    fileItem <- JR.aget(fileItemArray, index)
                    name <- JR.send(fileItem, "jm_getName_0")
                    if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", name)) {
                        JR.send(specialRequest, "jm_put_2", JR.send(fileItem, "jm_getFieldName_0"), JR.send(fileItem, "jm_getString_0"))
                    } else {
                        JR.send(specialRequest, "jm_put_2", JR.send(fileItem, "jm_getFieldName_0"), fileItem)
                    }
                        index <- JR.i32(index + 1)
                    }
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Special Request Data: ", JR.str(JR.toString(specialRequest))), this, "processMultipartRequest()")
                }
                JR.send(this, "jm_setSpecial_0")
                JR.send(this, "jm_setMap_1", specialRequest)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, InvalidContentTypeException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", "Using Normal RequestParams", this, "processMultipartRequest()")
            }
            JR.sendSuper(MultipartRequestParams.jclass, this, "jm_setMap_1", JR.send(request, "jm_getParameterMap_0"))
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUESTERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", "Should Not Occur", this, "processMultipartRequest()")
            }
            JR.sendSuper(MultipartRequestParams.jclass, this, "jm_setMap_1", JR.send(request, "jm_getParameterMap_0"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipartRequestParams.jclass, "jm_processMultipartRequest_1", MultipartRequestParams.jvm_processMultipartRequest_1)

MultipartRequestParams.jvm_toHashMap_0 <- function(this) {
        if (this$special) {
            return(JR.send(this, "jm_getMap_0"))
        } else {
            return(JR.sendSuper(MultipartRequestParams.jclass, this, "jm_toHashMap_0"))
        }
}
JR.defineMethod(MultipartRequestParams.jclass, "jm_toHashMap_0", MultipartRequestParams.jvm_toHashMap_0)



