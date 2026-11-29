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
# package org.allbinary.logic.control.workflow

RequestWorkFlowFactory.jclass <- JR.newClass("RequestWorkFlowFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RequestWorkFlowFactory.jclinitDone <- FALSE
RequestWorkFlowFactory.jclinit <- function() {
    if (!RequestWorkFlowFactory.jclinitDone) {
        RequestWorkFlowFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RequestWorkFlowFactory.jfields <- function(this) {
    invisible(NULL)
}

RequestWorkFlowFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RequestWorkFlowFactory.jfields(this)
    invisible(this)
}
RequestWorkFlowFactory.jnew_0 <- function() { this <- JR.newObject(RequestWorkFlowFactory.jclass); RequestWorkFlowFactory.jinit_0(this); this }

RequestWorkFlowFactory.jm_getInstance_4 <- function(request, response, servletConfig, servletContext) {
        httpRequest <- request
        requestCommand <- JR.send(httpRequest, "jm_getPathInfo_0")
        index <- JR.indexOf(requestCommand, JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        storeName <- JR.substring(requestCommand, 0, index)
        requestName <- JR.substring(requestCommand, index, JR.length(requestCommand))
        return(JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_get_2", requestName, storeName))
}

RequestWorkFlowFactory.jm_getInstance_2 <- function(hashMap, pageContext) {
        workFlowName <- JR.send(JR.send(pageContext, "jm_getRequest_0"), "jm_getParameter_1", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"))
        weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        storeName <- JR.send(weblisketSession, "jm_getStoreName_0")
        return(JR.send(JR.send(WorkFlowEntityFactory.jm_getInstance_0(), "jm_create2_0"), "jm_get_2", workFlowName, storeName))
}



