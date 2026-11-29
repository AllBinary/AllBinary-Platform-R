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
# package org.allbinary.servlet.file

UploadFileServlet.jclass <- JR.newClass("UploadFileServlet", function() HttpServlet.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, requestHashMap = NULL, fileName = NULL), FALSE)
UploadFileServlet.jclinitDone <- FALSE
UploadFileServlet.jclinit <- function() {
    if (!UploadFileServlet.jclinitDone) {
        UploadFileServlet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UploadFileServlet.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}
UploadFileServlet.jinit_0 <- function(this) {
    HttpServlet.jinit_0(this)
    UploadFileServlet.jfields(this)
    invisible(this)
}
UploadFileServlet.jnew_0 <- function() { this <- JR.newObject(UploadFileServlet.jclass); UploadFileServlet.jinit_0(this); this }

UploadFileServlet.jvm_processRequest_2 <- function(this, request, response) {
        isError <- FALSE
        inputStream <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(BlisketServletUtil.jm_getInstance_0(), "jm_init_1", request)
            this$requestHashMap <- JR.send(MultipartRequestParams.jnew_1(request), "jm_toHashMap_0")
            filePath <- JR.send(this$requestHashMap, "jm_get_1", JR.get(FileUploadData.jm_getInstance_0(), "UPLOAD_TO_FILE_PATH"))
            if (is.null(filePath)) {
                isError <- TRUE
                JR.send(response, "jm_sendError_1", HttpServletResponse.jstatic_SC_NOT_FOUND())
                return(invisible(NULL))
            }
            hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            authenticationHelper <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", hashMap, request)
            if (JR.send(authenticationHelper, "jm_isAuthenticated_0")) {
                if (JR.send(AuthenticationHelperUtil.jm_getInstance_0(), "jm_isAuthorized_2", authenticationHelper, filePath)) {
                    JR.send(this, "jm_saveFile_1", filePath)
                    JR.send(response, "jm_setContentType_1", "text/plain")
                    JR.send(JR.send(response, "jm_getOutputStream_0"), "jm_write_1", JR.getBytes("OK!"))
                } else {
                    isError <- TRUE
                    JR.send(response, "jm_sendError_2", HttpServletResponse.jstatic_SC_UNAUTHORIZED(), "You are not Authorized")
                }
            } else {
                isError <- TRUE
                JR.send(response, "jm_sendError_2", HttpServletResponse.jstatic_SC_UNAUTHORIZED(), "Please Login")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processRequest()", e)
            }
            isError <- TRUE
            JR.send(response, "jm_sendError_1", HttpServletResponse.jstatic_SC_NOT_FOUND())
            } else JR.throw(jcaught1)
        }
        }, finally = {
            if (!isError) {
                JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", JR.send(response, "jm_getOutputStream_0"))
            }
            if (!JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", inputStream)) {
                invisible(NULL)
            }
        })
}
JR.defineMethod(UploadFileServlet.jclass, "jm_processRequest_2", UploadFileServlet.jvm_processRequest_2)

UploadFileServlet.jvm_saveFile_1 <- function(this, filePath) {
        fileOutputStream <- NULL
        tryCatch({
            {
            fileItem <- JR.send(this$requestHashMap, "jm_get_1", JR.get(FileUploadData.jm_getInstance_0(), "FILE_DATA"))
            if (!is.null(fileItem) && JR.send(fileItem, "jm_getSize_0") > 1) {
                this$fileName <- JR.send(HttpRequestUtil.jm_getInstance_0(), "jm_generateFileName_1", JR.send(fileItem, "jm_getName_0"))
                if (JR.endsWith(filePath, "/") || JR.endsWith(filePath, "\\")) {
                    filePath <- JR.concat(JR.str(filePath), JR.str(this$fileName))
                }
                file <- AbFile.jm_createAbFile_1(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(filePath)))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "Uploaded File: ")
                    JR.send(stringBuffer, "jm_append_1", this$fileName)
                    JR.send(stringBuffer, "jm_append_1", " New File: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getPath_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "saveFile()")
                }
                HttpFileUploadUtil.jm_log_1(fileItem)
                byteArray <- JR.send(fileItem, "jm_get_0")
                if (JR.send(file, "jm_isFile_0")) {
                    JR.send(file, "jm_delete_0")
                    JR.send(file, "jm_createNewFile_0")
                }
                fileOutputStream <- AbFileOutputStream.jm_createFromAbFile_1(file)
                JR.send(fileOutputStream, "jm_write_1", byteArray)
            }
        }
        }, finally = {
            if (!is.null(fileOutputStream)) {
                JR.send(fileOutputStream, "jm_close_0")
            }
        })
}
JR.defineMethod(UploadFileServlet.jclass, "jm_saveFile_1", UploadFileServlet.jvm_saveFile_1)

UploadFileServlet.jvm_doGet_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(UploadFileServlet.jclass, "jm_doGet_2", UploadFileServlet.jvm_doGet_2)

UploadFileServlet.jvm_doPost_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(UploadFileServlet.jclass, "jm_doPost_2", UploadFileServlet.jvm_doPost_2)

UploadFileServlet.jvm_getServletInfo_0 <- function(this) {
        return("Upload Cloud Files")
}
JR.defineMethod(UploadFileServlet.jclass, "jm_getServletInfo_0", UploadFileServlet.jvm_getServletInfo_0)



