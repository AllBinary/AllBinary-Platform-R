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
# package taghelpers

ViewHelper.jclass <- JR.newClass("ViewHelper", function() JObject.jclass, function() list(TransformInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, abeClientInformation = NULL, componentInterface = NULL, NO_TYPE = 0), FALSE)
ViewHelper.jclinitDone <- FALSE
ViewHelper.jclinit <- function() {
    if (!ViewHelper.jclinitDone) {
        ViewHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    this$NO_TYPE <- 0
    invisible(NULL)
}

ViewHelper.jinit_2 <- function(this, hashMap, pageContext) {
    JObject.jinit_0(this)
    ViewHelper.jfields(this)
        this$componentInterface <- JR.send(TransformFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, hashMap, pageContext)
    invisible(this)
}
ViewHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ViewHelper.jclass); ViewHelper.jinit_2(this, jp1, jp2); this }

ViewHelper.jvm_getTypeId_0 <- function(this) {
        return(this$NO_TYPE)
}
JR.defineMethod(ViewHelper.jclass, "jm_getTypeId_0", ViewHelper.jvm_getTypeId_0)

ViewHelper.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(this$componentInterface, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to View: "
            if (!is.null(this$componentInterface)) {
                error <- JR.concat(error, JR.str(JR.className(this$componentInterface)))
            } else {
                error <- JR.concat(error, JR.str("Unknown"))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ViewHelper.jclass, "jm_view_0", ViewHelper.jvm_view_0)

ViewHelper.jvm_toXmlDoc_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.throw(Exception.jnew_1(JR.concat("Hmm: ", JR.str(JR.send(JR.send(this$componentInterface, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0")))))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to View: "
            if (!is.null(this$componentInterface)) {
                error <- JR.concat(error, JR.str(JR.className(this$componentInterface)))
            } else {
                error <- JR.concat(error, JR.str("Unknown"))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ViewHelper.jclass, "jm_toXmlDoc_0", ViewHelper.jvm_toXmlDoc_0)

ViewHelper.jvm_getViewObject_0 <- function(this) {
        return(this$componentInterface)
}
JR.defineMethod(ViewHelper.jclass, "jm_getViewObject_0", ViewHelper.jvm_getViewObject_0)

ViewHelper.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.send(this$componentInterface, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(ViewHelper.jclass, "jm_getTransformInfoInterface_0", ViewHelper.jvm_getTransformInfoInterface_0)

ViewHelper.jvm_getTransformDocumentInterface_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ViewHelper.jclass, "jm_getTransformDocumentInterface_0", ViewHelper.jvm_getTransformDocumentInterface_0)

ViewHelper.jvm_setTransformDocumentInterface_1 <- function(this, viewDocumentInterface) {
        return(invisible(NULL))
}
JR.defineMethod(ViewHelper.jclass, "jm_setTransformDocumentInterface_1", ViewHelper.jvm_setTransformDocumentInterface_1)



