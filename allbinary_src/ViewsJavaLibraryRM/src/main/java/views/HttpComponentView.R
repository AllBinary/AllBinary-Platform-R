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

HttpComponentView.jclass <- JR.newClass("HttpComponentView", function() TransformInfoHttpComposite.jclass, function() list(TransformInterface.jclass),
    list(logUtil = NULL, abeClientInformation = NULL, domNodeInterfaceVector = NULL, transformDocumentInterface = NULL, NO_TYPE = 0), FALSE)
HttpComponentView.jclinitDone <- FALSE
HttpComponentView.jclinit <- function() {
    if (!HttpComponentView.jclinitDone) {
        HttpComponentView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HttpComponentView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$NO_TYPE <- 0
    invisible(NULL)
}

HttpComponentView.jinit_1 <- function(this, transformInfoInterface) {
        TransformInfoHttpComposite.jinit_1(this, transformInfoInterface)
        HttpComponentView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        this$domNodeInterfaceVector <- BasicArrayListD.jnew_0()
        JR.send(this, "jm_setTransformDocumentInterface_1", TransformHttpRequestDocumentFactory.jm_getInstance_2(JR.send(this, "jm_getPageContext_0"), JR.send(this, "jm_getWeblisketSession_0")))
    invisible(this)
}
HttpComponentView.jnew_1 <- function(jp1) { this <- JR.newObject(HttpComponentView.jclass); HttpComponentView.jinit_1(this, jp1); this }

HttpComponentView.jvm_getTypeId_0 <- function(this) {
        return(this$NO_TYPE)
}
JR.defineMethod(HttpComponentView.jclass, "jm_getTypeId_0", HttpComponentView.jvm_getTypeId_0)

HttpComponentView.jvm_getTransformDocumentInterface_0 <- function(this) {
        return(this$transformDocumentInterface)
}
JR.defineMethod(HttpComponentView.jclass, "jm_getTransformDocumentInterface_0", HttpComponentView.jvm_getTransformDocumentInterface_0)

HttpComponentView.jvm_setTransformDocumentInterface_1 <- function(this, transformDocumentInterface) {
        this$transformDocumentInterface <- transformDocumentInterface
}
JR.defineMethod(HttpComponentView.jclass, "jm_setTransformDocumentInterface_1", HttpComponentView.jvm_setTransformDocumentInterface_1)

HttpComponentView.jvm_addDomNodeInterface_1 <- function(this, domNodeInterface) {
        JR.send(this$domNodeInterfaceVector, "jm_add_1", domNodeInterface)
}
JR.defineMethod(HttpComponentView.jclass, "jm_addDomNodeInterface_1", HttpComponentView.jvm_addDomNodeInterface_1)

HttpComponentView.jvm_toXmlDoc_0 <- function(this) {
        jcaught1 <- tryCatch({
            size <- JR.send(this$domNodeInterfaceVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                domNodeInterface <- JR.send(this$domNodeInterfaceVector, "jm_get_1", index)
                JR.send(JR.send(this$transformDocumentInterface, "jm_getBaseNode_0"), "jm_appendChild_1", JR.send(domNodeInterface, "jm_toXmlNode_1", JR.send(this$transformDocumentInterface, "jm_getDoc_0")))
                    index <- JR.i32(index + 1)
                }
            }
            return(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlDoc()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HttpComponentView.jclass, "jm_toXmlDoc_0", HttpComponentView.jvm_toXmlDoc_0)

HttpComponentView.jvm_getDoc_0 <- function(this) {
        document <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getDataDocument_0")
        node <- DomNodeHelper.jm_getFirstChildElement_1(document)
        if (!is.null(node)) {
            dataNode <- JR.send(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0"), "jm_importNode_2", node, TRUE)
            if (!is.null(dataNode)) {
                JR.send(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getBaseNode_0"), "jm_appendChild_1", dataNode)
            }
        }
        return(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0"))
}
JR.defineMethod(HttpComponentView.jclass, "jm_getDoc_0", HttpComponentView.jvm_getDoc_0)

HttpComponentView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_toXmlDoc_0")
            success <- XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_getDoc_0"))
            result <- JR.send(BasicTransformer.jnew_2(this$abeClientInformation, JR.send(this, "jm_getTransformInfoInterface_0")), "jm_translate_1", success)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HttpComponentView.jclass, "jm_view_0", HttpComponentView.jvm_view_0)

HttpComponentView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(HttpComponentView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(HttpComponentView.jclass, "jm_getTransformInfoInterface_0", HttpComponentView.jvm_getTransformInfoInterface_0)



