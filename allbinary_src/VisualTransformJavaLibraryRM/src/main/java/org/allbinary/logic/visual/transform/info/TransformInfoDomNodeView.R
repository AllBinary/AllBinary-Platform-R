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
# package org.allbinary.logic.visual.transform.info

TransformInfoDomNodeView.jclass <- JR.newClass("TransformInfoDomNodeView", function() TransformInfoDomNode.jclass, function() list(DomNodeInterface.jclass),
    list(), FALSE)
TransformInfoDomNodeView.jclinitDone <- FALSE
TransformInfoDomNodeView.jclinit <- function() {
    if (!TransformInfoDomNodeView.jclinitDone) {
        TransformInfoDomNodeView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoDomNodeView.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoDomNodeView.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
TransformInfoDomNodeView.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoDomNodeView.jclass); TransformInfoDomNodeView.jinit_2(this, jp1, jp2); this }

TransformInfoDomNodeView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
TransformInfoDomNodeView.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoDomNodeView.jclass); TransformInfoDomNodeView.jinit_1(this, jp1); this }

TransformInfoDomNodeView.jvm_toXmlNode_1 <- function(this, document) {
        transformInfoData <- TransformInfoData.jm_getInstance_0()
        subViewNode <- JR.send(document, "jm_createElement_1", JR.get(transformInfoData, "NAME"))
        viewNameAttr <- JR.send(document, "jm_createAttribute_1", JR.get(transformInfoData, "NAME"))
        JR.send(viewNameAttr, "jm_setValue_1", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"))
        componentNodeAttributes <- JR.send(subViewNode, "jm_getAttributes_0")
        JR.send(componentNodeAttributes, "jm_setNamedItem_1", viewNameAttr)
        if (!is.null(JR.send(this, "jm_getMappedName_0"))) {
            mappedNameAttr <- JR.send(document, "jm_createAttribute_1", JR.get(transformInfoData, "MAPPED"))
            JR.send(mappedNameAttr, "jm_setValue_1", JR.send(this, "jm_getMappedName_0"))
            JR.send(componentNodeAttributes, "jm_setNamedItem_1", mappedNameAttr)
        }
        return(subViewNode)
}
JR.defineMethod(TransformInfoDomNodeView.jclass, "jm_toXmlNode_1", TransformInfoDomNodeView.jvm_toXmlNode_1)



