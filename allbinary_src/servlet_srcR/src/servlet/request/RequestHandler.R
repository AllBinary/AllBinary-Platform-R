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
# package servlet.request

RequestHandler.jclass <- JR.newClass("RequestHandler", function() HttpServlet.jclass, function() list(),
    list(logUtil = NULL), FALSE)
RequestHandler.jclinitDone <- FALSE
RequestHandler.jclinit <- function() {
    if (!RequestHandler.jclinitDone) {
        RequestHandler.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RequestHandler.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
RequestHandler.jinit_0 <- function(this) {
    HttpServlet.jinit_0(this)
    RequestHandler.jfields(this)
    invisible(this)
}
RequestHandler.jnew_0 <- function() { this <- JR.newObject(RequestHandler.jclass); RequestHandler.jinit_0(this); this }

RequestHandler.jvm_init_1 <- function(this, config) {
        JR.sendSuper(RequestHandler.jclass, this, "jm_init_1", config)
}
JR.defineMethod(RequestHandler.jclass, "jm_init_1", RequestHandler.jvm_init_1)

RequestHandler.jvm_destroy_0 <- function(this) {
}
JR.defineMethod(RequestHandler.jclass, "jm_destroy_0", RequestHandler.jvm_destroy_0)

RequestHandler.jvm_processRequest_2 <- function(this, request, response) {
        jcaught1 <- tryCatch({
            JR.send(response, "jm_setContentType_1", "text/html")
            out <- JR.send(response, "jm_getWriter_0")
            workflowInterface <- RequestWorkFlowFactory.jm_getInstance_4(request, response, JR.send(this, "jm_getServletConfig_0"), JR.send(this, "jm_getServletContext_0"))
            if (!is.null(workflowInterface)) {
                JR.send(out, "jm_print_1", JR.send(workflowInterface, "jm_process_0"))
            }
            JR.send(out, "jm_flush_0")
            JR.send(out, "jm_close_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SERVLETERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Servlet LicensingException", this, "processRequest()", e)
            }
            JR.send(response, "jm_sendRedirect_1", JR.get(JR.get(JR.get(this$abcs, "globals"), "URLGLOBALS"), "LICENSEERRORPAGE"))
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SERVLETERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Servlet Exception", this, "processRequest()", e)
            }
            JR.send(response, "jm_sendRedirect_1", JR.get(JR.get(JR.get(this$abcs, "globals"), "URLGLOBALS"), "ERRORPAGE"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RequestHandler.jclass, "jm_processRequest_2", RequestHandler.jvm_processRequest_2)

RequestHandler.jvm_doGet_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(RequestHandler.jclass, "jm_doGet_2", RequestHandler.jvm_doGet_2)

RequestHandler.jvm_doPost_2 <- function(this, request, response) {
        JR.send(this, "jm_processRequest_2", request, response)
}
JR.defineMethod(RequestHandler.jclass, "jm_doPost_2", RequestHandler.jvm_doPost_2)

RequestHandler.jvm_getServletInfo_0 <- function(this) {
        return("WorkFlow Request Handler")
}
JR.defineMethod(RequestHandler.jclass, "jm_getServletInfo_0", RequestHandler.jvm_getServletInfo_0)



