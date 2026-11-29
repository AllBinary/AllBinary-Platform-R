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

AbResponseHandler.jclass <- JR.newClass("AbResponseHandler", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AbResponseHandler.jclinitDone <- FALSE
AbResponseHandler.jclinit <- function() {
    if (!AbResponseHandler.jclinitDone) {
        AbResponseHandler.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbResponseHandler.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AbResponseHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbResponseHandler.jfields(this)
    invisible(this)
}
AbResponseHandler.jnew_0 <- function() { this <- JR.newObject(AbResponseHandler.jclass); AbResponseHandler.jinit_0(this); this }

AbResponseHandler.jm_sendJspTagRedirect_2 <- function(pageContext, e) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            }
            AbResponseHandler.jm_sendRedirect_2(pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "ERRORPAGE"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e2 <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LICENSINGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            }
            JR.throw(JspTagException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

AbResponseHandler.jm_sendServletRedirect_2 <- function(pageContext, e) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            }
            AbResponseHandler.jm_sendRedirect_2(pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "ERRORPAGE"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e2 <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LICENSINGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            }
            JR.throw(ServletException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

AbResponseHandler.jm_sendJspTagLicensingRedirect_2 <- function(pageContext, e) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", e)
            }
            AbResponseHandler.jm_sendRedirect_2(pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "LICENSEERRORPAGE"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e2 <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LICENSINGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", e)
            }
            JR.throw(JspTagException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

AbResponseHandler.jm_sendServletLicensingRedirect_2 <- function(pageContext, e) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", e)
            }
            AbResponseHandler.jm_sendRedirect_2(pageContext, JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "LICENSEERRORPAGE"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e2 <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "LICENSINGERROR"))) {
                JR.send(logUtil, "jm_put_4", "Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", e)
            }
            JR.throw(ServletException.jnew_0())
            } else JR.throw(jcaught1)
        }
}

AbResponseHandler.jm_sendRedirect_2 <- function(pageContext, page) {
        request <- JR.send(pageContext, "jm_getRequest_0")
        response <- JR.send(pageContext, "jm_getResponse_0")
        requestDispatcher <- JR.send(request, "jm_getRequestDispatcher_1", page)
        if (JR.send(response, "jm_isCommitted_0")) {
            JR.send(response, "jm_sendRedirect_1", page)
        } else {
            jcaught1 <- tryCatch({
                JR.send(requestDispatcher, "jm_forward_2", request, response)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(JR.send(pageContext, "jm_getOut_0"), "jm_print_1", JR.concat("Error: ", JR.str(page)))
                } else JR.throw(jcaught1)
            }
        }
}



