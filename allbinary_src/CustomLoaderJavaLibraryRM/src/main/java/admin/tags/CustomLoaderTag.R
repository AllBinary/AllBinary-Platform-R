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
# package admin.tags

CustomLoaderTag.jclass <- JR.newClass("CustomLoaderTag", function() CustomTagSupport.jclass, function() list(),
    list(logUtil = NULL, command = NULL, webappPath = NULL, propertiesHashMap = NULL), FALSE)
CustomLoaderTag.jclinitDone <- FALSE
CustomLoaderTag.jclinit <- function() {
    if (!CustomLoaderTag.jclinitDone) {
        CustomLoaderTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomLoaderTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CustomLoaderTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    CustomLoaderTag.jfields(this)
    invisible(this)
}
CustomLoaderTag.jnew_0 <- function() { this <- JR.newObject(CustomLoaderTag.jclass); CustomLoaderTag.jinit_0(this); this }

CustomLoaderTag.jvm_setCommand_1 <- function(this, command) {
        this$command <- command
}
JR.defineMethod(CustomLoaderTag.jclass, "jm_setCommand_1", CustomLoaderTag.jvm_setCommand_1)

CustomLoaderTag.jvm_setWebappPath_1 <- function(this, value) {
        this$webappPath <- value
}
JR.defineMethod(CustomLoaderTag.jclass, "jm_setWebappPath_1", CustomLoaderTag.jvm_setWebappPath_1)

CustomLoaderTag.jvm_setCustomLoaderWebappPath_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(CustomLoaderHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            helperClass <- JR.className(anyType)
            methodParams <- JR.arrayOf(list(), JR.className(this$webappPath))
            methodArgs <- JR.arrayOf(list(), this$webappPath)
            setMethod <- JR.send(helperClass, "jm_getMethod_2", "setWebappPath", methodParams)
            JR.send(setMethod, "jm_invoke_2", anyType, methodArgs)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setCustomLoaderWebappPath()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomLoaderTag.jclass, "jm_setCustomLoaderWebappPath_0", CustomLoaderTag.jvm_setCustomLoaderWebappPath_0)

CustomLoaderTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            if (!is.null(this$command)) {
                this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
                if (JR.compareTo(this$command, GLOBALS2.jstatic_SET()) == 0) {
                    JR.send(this, "jm_setCustomLoaderWebappPath_0")
                }
            }
            return(CustomTagSupport.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(CustomTagSupport.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(CustomTagSupport.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomLoaderTag.jclass, "jm_doStartTag_0", CustomLoaderTag.jvm_doStartTag_0)



