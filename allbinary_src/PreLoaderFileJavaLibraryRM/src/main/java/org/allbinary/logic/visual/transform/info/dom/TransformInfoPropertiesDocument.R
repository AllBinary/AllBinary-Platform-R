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
# package org.allbinary.logic.visual.transform.info.dom

TransformInfoPropertiesDocument.jclass <- JR.newClass("TransformInfoPropertiesDocument", function() JObject.jclass, function() list(),
    list(logUtil = NULL, document = NULL), FALSE)
TransformInfoPropertiesDocument.jclinitDone <- FALSE
TransformInfoPropertiesDocument.jclinit <- function() {
    if (!TransformInfoPropertiesDocument.jclinitDone) {
        TransformInfoPropertiesDocument.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoPropertiesDocument.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TransformInfoPropertiesDocument.jinit_1 <- function(this, filePath) {
    JObject.jinit_0(this)
    TransformInfoPropertiesDocument.jfields(this)
        xmlFile <- AbFile.jm_createAbFile_1(filePath)
        this$document <- DomDocumentFileHelper.jm_createDocument_1(xmlFile)
    invisible(this)
}
TransformInfoPropertiesDocument.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoPropertiesDocument.jclass); TransformInfoPropertiesDocument.jinit_1(this, jp1); this }

TransformInfoPropertiesDocument.jvm_toTransformInfoPropertiesHashMap_0 <- function(this) {
        jcaught1 <- tryCatch({
            transformInfoPropertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            transformInfosNode <- JR.send(JR.send(this$document, "jm_getElementsByTagName_1", JR.get(TransformInfosData.jm_getInstance_0(), "NAME")), "jm_item_1", 0)
            transformInfosChildNodeList <- JR.send(transformInfosNode, "jm_getChildNodes_0")
            transformInfoNodeVector <- DomSearchHelper.jm_getAllNodes_2(JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), transformInfosChildNodeList)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Size: ", JR.str(JR.send(transformInfoNodeVector, "jm_size_0"))), this, "toTransformInfoPropertiesHashMap()")
            }
            size <- JR.send(transformInfoNodeVector, "jm_size_0")
            node <- NULL
            transformInfoProperties <- NULL
            {
                index <- 0
                while (index < size) {
                node <- JR.send(transformInfoNodeVector, "jm_get_1", index)
                transformInfoProperties <- JR.send(TransformInfoPropertiesFactory.jm_getInstance_0(), "jm_getInstance_1", node)
                JR.send(transformInfoPropertiesHashMap, "jm_put_2", JR.send(transformInfoProperties, "jm_getName_0"), transformInfoProperties)
                    index <- JR.i32(index + 1)
                }
            }
            return(transformInfoPropertiesHashMap)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "toTransformInfoPropertiesHashMap()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoPropertiesDocument.jclass, "jm_toTransformInfoPropertiesHashMap_0", TransformInfoPropertiesDocument.jvm_toTransformInfoPropertiesHashMap_0)



