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
# package views

CustomUriTransformView.jclass <- JR.newClass("CustomUriTransformView", function() JObject.jclass, function() list(TransformInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, abeClientInformation = NULL, transformInfoInterface = NULL, transformDocumentInterface = NULL, NO_TYPE = 0), FALSE)
CustomUriTransformView.jclinitDone <- FALSE
CustomUriTransformView.jclinit <- function() {
    if (!CustomUriTransformView.jclinitDone) {
        CustomUriTransformView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomUriTransformView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$NO_TYPE <- 0
    invisible(NULL)
}

CustomUriTransformView.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    CustomUriTransformView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_setTransformInfoInterface_1", transformInfoInterface)
        JR.send(this, "jm_setTransformDocumentInterface_1", TransformDocumentFactory.jm_getInstance_0())
    invisible(this)
}
CustomUriTransformView.jnew_1 <- function(jp1) { this <- JR.newObject(CustomUriTransformView.jclass); CustomUriTransformView.jinit_1(this, jp1); this }

CustomUriTransformView.jvm_getTypeId_0 <- function(this) {
        return(this$NO_TYPE)
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_getTypeId_0", CustomUriTransformView.jvm_getTypeId_0)

CustomUriTransformView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(this$transformInfoInterface)
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_getTransformInfoInterface_0", CustomUriTransformView.jvm_getTransformInfoInterface_0)

CustomUriTransformView.jvm_setTransformInfoInterface_1 <- function(this, transformInfoInterface) {
        this$transformInfoInterface <- transformInfoInterface
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_setTransformInfoInterface_1", CustomUriTransformView.jvm_setTransformInfoInterface_1)

CustomUriTransformView.jvm_getTransformDocumentInterface_0 <- function(this) {
        return(this$transformDocumentInterface)
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_getTransformDocumentInterface_0", CustomUriTransformView.jvm_getTransformDocumentInterface_0)

CustomUriTransformView.jvm_setTransformDocumentInterface_1 <- function(this, transformDocumentInterface) {
        this$transformDocumentInterface <- transformDocumentInterface
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_setTransformDocumentInterface_1", CustomUriTransformView.jvm_setTransformDocumentInterface_1)

CustomUriTransformView.jvm_toXmlDoc_0 <- function(this) {
        return(JR.send(this$transformDocumentInterface, "jm_getDoc_0"))
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_toXmlDoc_0", CustomUriTransformView.jvm_toXmlDoc_0)

CustomUriTransformView.jvm_getDoc_0 <- function(this) {
        document <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getDataDocument_0")
        dataNode <- JR.send(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0"), "jm_importNode_2", JR.send(document, "jm_getFirstChild_0"), TRUE)
        if (!is.null(dataNode)) {
            JR.send(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getBaseNode_0"), "jm_appendChild_1", dataNode)
        }
        return(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0"))
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_getDoc_0", CustomUriTransformView.jvm_getDoc_0)

CustomUriTransformView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_getDoc_0"))
            result <- JR.send(TransformInfoCustomUriTransformer.jnew_2(this$abeClientInformation, JR.send(this, "jm_getTransformInfoInterface_0")), "jm_translate_1", success)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomUriTransformView.jclass, "jm_view_0", CustomUriTransformView.jvm_view_0)



