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

TransformInfoDomNode.jclass <- JR.newClass("TransformInfoDomNode", function() JObject.jclass, function() list(),
    list(logUtil = NULL, transformInfoInterface = NULL, mappedName = NULL), FALSE)
TransformInfoDomNode.jclinitDone <- FALSE
TransformInfoDomNode.jclinit <- function() {
    if (!TransformInfoDomNode.jclinitDone) {
        TransformInfoDomNode.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoDomNode.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformInfoDomNode.jinit_1 <- function(this, jp1) {
    invisible(this)
}
TransformInfoDomNode.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoDomNode.jclass); TransformInfoDomNode.jinit_1(this, jp1); this }

TransformInfoDomNode.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
TransformInfoDomNode.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoDomNode.jclass); TransformInfoDomNode.jinit_2(this, jp1, jp2); this }

TransformInfoDomNode.jvm_getTransformInfoInterface_0 <- function(this) {
        return(this$transformInfoInterface)
}
JR.defineMethod(TransformInfoDomNode.jclass, "jm_getTransformInfoInterface_0", TransformInfoDomNode.jvm_getTransformInfoInterface_0)

TransformInfoDomNode.jvm_getMappedName_0 <- function(this) {
        return(this$mappedName)
}
JR.defineMethod(TransformInfoDomNode.jclass, "jm_getMappedName_0", TransformInfoDomNode.jvm_getMappedName_0)

TransformInfoDomNode.jvm_getReplaceKey_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "<transform:component name=\"")
        JR.send(stringBuffer, "jm_append_1", "body")
        JR.send(stringBuffer, "jm_append_1", "\"/>")
        key <- JR.toString(stringBuffer)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Component Key: ", JR.str(key)), this, "getReplaceKey()")
        }
        return(key)
}
JR.defineMethod(TransformInfoDomNode.jclass, "jm_getReplaceKey_0", TransformInfoDomNode.jvm_getReplaceKey_0)



