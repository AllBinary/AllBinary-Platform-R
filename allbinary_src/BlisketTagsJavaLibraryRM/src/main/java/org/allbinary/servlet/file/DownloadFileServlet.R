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

DownloadFileServlet.jclass <- JR.newClass("DownloadFileServlet", function() HttpServlet.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, DOWNLOAD = NULL, DEFAULT_BUFFER_SIZE = 0), FALSE)
DownloadFileServlet.jclinitDone <- FALSE
DownloadFileServlet.jclinit <- function() {
    if (!DownloadFileServlet.jclinitDone) {
        DownloadFileServlet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadFileServlet.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$DOWNLOAD <- "download"
    this$DEFAULT_BUFFER_SIZE <- 16384
    invisible(NULL)
}
DownloadFileServlet.jinit_0 <- function(this) {
    HttpServlet.jinit_0(this)
    DownloadFileServlet.jfields(this)
    invisible(this)
}
DownloadFileServlet.jnew_0 <- function() { this <- JR.newObject(DownloadFileServlet.jclass); DownloadFileServlet.jinit_0(this); this }

DownloadFileServlet.jvm_processRequest_2 <- function(this, request, response) {
        inputStream <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(BlisketServletUtil.jm_getInstance_0(), "jm_init_1", request)
            requestPath <- JR.send(request, "jm_getRequestURI_0")
            if (is.null(requestPath)) {
                JR.send(response, "jm_sendError_1", HttpServletResponse.jstatic_SC_NOT_FOUND())
                return(invisible(NULL))
            }
            beginIndex <- JR.indexOf(requestPath, this$DOWNLOAD)
            filePath <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (beginIndex >= 0) {
                filePath <- JR.substring(requestPath, JR.i32(beginIndex + JR.length(this$DOWNLOAD)))
            } else {
                JR.send(response, "jm_sendError_1", HttpServletResponse.jstatic_SC_NOT_FOUND())
            }
            file <- AbFile.jm_createAbFile_1(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(filePath)))
            if (!JR.send(file, "jm_exists_0")) {
                JR.send(response, "jm_sendError_1", HttpServletResponse.jstatic_SC_NOT_FOUND())
                return(invisible(NULL))
            }
            hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            authenticationHelper <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", hashMap, request)
            if (JR.send(authenticationHelper, "jm_isAuthenticated_0")) {
                if (JR.send(AuthenticationHelperUtil.jm_getInstance_0(), "jm_isAuthorized_2", authenticationHelper, filePath)) {
                    inputStream <- JR.send(CloudStreamUtil.jm_getInstance_0(), "jm_getFile_1", file)
                    contentType <- JR.send(JR.send(this, "jm_getServletContext_0"), "jm_getMimeType_1", JR.send(file, "jm_getName_0"))
                    if (is.null(contentType)) {
                        contentType <- "application/octet-stream"
                    }
                    JR.send(response, "jm_reset_0")
                    JR.send(response, "jm_setBufferSize_1", this$DEFAULT_BUFFER_SIZE)
                    JR.send(response, "jm_setContentType_1", contentType)
                    JR.send(response, "jm_setHeader_2", "Content-Length", JR.str(JR.send(file, "jm_length_0")))
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "attachment; filename=\"")
                    JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getName_0"))
                    JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "QUOTE"))
                    JR.send(response, "jm_setHeader_2", "Content-Disposition", JR.toString(stringBuffer))
                    JR.send(StreamUtil.jm_getInstance_0(), "jm_get_3", inputStream, JR.send(response, "jm_getOutputStream_0"), JR.newArray(0, 16348))
                } else {
                    JR.send(response, "jm_sendError_2", HttpServletResponse.jstatic_SC_UNAUTHORIZED(), "You are not Authorized")
                }
            } else {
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
            JR.send(response, "jm_sendError_1", HttpServletResponse.jstatic_SC_NOT_FOUND())
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", JR.send(response, "jm_getOutputStream_0"))
            if (!JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", inputStream)) {
                invisible(NULL)
            }
        })
}
JR.defineMethod(DownloadFileServlet.jclass, "jm_processRequest_2", DownloadFileServlet.jvm_processRequest_2)

DownloadFileServlet.jvm_doGet_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(DownloadFileServlet.jclass, "jm_doGet_2", DownloadFileServlet.jvm_doGet_2)

DownloadFileServlet.jvm_doPost_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(DownloadFileServlet.jclass, "jm_doPost_2", DownloadFileServlet.jvm_doPost_2)

DownloadFileServlet.jvm_getServletInfo_0 <- function(this) {
        return("Serves Up Cloud Files")
}
JR.defineMethod(DownloadFileServlet.jclass, "jm_getServletInfo_0", DownloadFileServlet.jvm_getServletInfo_0)



