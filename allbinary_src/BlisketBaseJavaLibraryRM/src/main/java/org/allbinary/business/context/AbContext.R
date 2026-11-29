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
# package org.allbinary.business.context

AbContext.jclass <- JR.newClass("AbContext", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, propertiesHashMap = NULL, pageContext = NULL), FALSE)
AbContext.jclinitDone <- FALSE
AbContext.jclinit <- function() {
    if (!AbContext.jclinitDone) {
        AbContext.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbContext.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbContext.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    JObject.jinit_0(this)
    AbContext.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        this$propertiesHashMap <- propertiesHashMap
        this$pageContext <- pageContext
    invisible(this)
}
AbContext.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AbContext.jclass); AbContext.jinit_2(this, jp1, jp2); this }

AbContext.jvm_getWeblisketSession_0 <- function(this) {
        return(WeblisketSession.jnew_2(this$propertiesHashMap, this$pageContext))
}
JR.defineMethod(AbContext.jclass, "jm_getWeblisketSession_0", AbContext.jvm_getWeblisketSession_0)

AbContext.jvm_getPageContext_0 <- function(this) {
        return(this$pageContext)
}
JR.defineMethod(AbContext.jclass, "jm_getPageContext_0", AbContext.jvm_getPageContext_0)

AbContext.jvm_getPropertiesHashMap_0 <- function(this) {
        return(this$propertiesHashMap)
}
JR.defineMethod(AbContext.jclass, "jm_getPropertiesHashMap_0", AbContext.jvm_getPropertiesHashMap_0)



