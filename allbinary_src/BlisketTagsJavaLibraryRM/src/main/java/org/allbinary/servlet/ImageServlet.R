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
# package org.allbinary.servlet

ImageServlet.jclass <- JR.newClass("ImageServlet", function() HttpServlet.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
ImageServlet.jclinitDone <- FALSE
ImageServlet.jclinit <- function() {
    if (!ImageServlet.jclinitDone) {
        ImageServlet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageServlet.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
ImageServlet.jinit_0 <- function(this) {
    HttpServlet.jinit_0(this)
    ImageServlet.jfields(this)
    invisible(this)
}
ImageServlet.jnew_0 <- function() { this <- JR.newObject(ImageServlet.jclass); ImageServlet.jinit_0(this); this }

ImageServlet.jvm_processRequest_2 <- function(this, request, response) {
        inputStream <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(BlisketServletUtil.jm_getInstance_0(), "jm_init_1", request)
            requestURI <- JR.send(request, "jm_getRequestURI_0")
            file <- AbFile.jm_createAbFile_1(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(requestURI)))
            inputStream <- JR.send(CloudStreamUtil.jm_getInstance_0(), "jm_getFileLocal_1", file)
            outputStream <- ByteArrayOutputStream.jnew_1(8000)
            byteArray <- JR.send(StreamUtil.jm_getInstance_0(), "jm_getByteArray_3", inputStream, outputStream, JR.newArray(0, 16384))
            JR.send(response, "jm_setContentType_1", "image/jpeg;charset=utf-8")
            JR.send(JR.send(response, "jm_getOutputStream_0"), "jm_write_1", byteArray)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processRequest()", e)
            }
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", JR.send(response, "jm_getOutputStream_0"))
            if (!JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", inputStream)) {
                JR.send(response, "jm_sendError_1", HttpServletResponse.jstatic_SC_NOT_FOUND())
            }
        })
}
JR.defineMethod(ImageServlet.jclass, "jm_processRequest_2", ImageServlet.jvm_processRequest_2)

ImageServlet.jvm_doGet_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(ImageServlet.jclass, "jm_doGet_2", ImageServlet.jvm_doGet_2)

ImageServlet.jvm_doPost_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(ImageServlet.jclass, "jm_doPost_2", ImageServlet.jvm_doPost_2)

ImageServlet.jvm_getServletInfo_0 <- function(this) {
        return("Serves Up Image")
}
JR.defineMethod(ImageServlet.jclass, "jm_getServletInfo_0", ImageServlet.jvm_getServletInfo_0)



