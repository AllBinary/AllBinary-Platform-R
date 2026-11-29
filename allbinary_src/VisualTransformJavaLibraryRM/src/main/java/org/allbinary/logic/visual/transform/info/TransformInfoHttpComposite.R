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

TransformInfoHttpComposite.jclass <- JR.newClass("TransformInfoHttpComposite", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, transformInfoInterface = NULL), FALSE)
TransformInfoHttpComposite.jclinitDone <- FALSE
TransformInfoHttpComposite.jclinit <- function() {
    if (!TransformInfoHttpComposite.jclinitDone) {
        TransformInfoHttpComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoHttpComposite.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TransformInfoHttpComposite.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    TransformInfoHttpComposite.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        this$transformInfoInterface <- transformInfoInterface
    invisible(this)
}
TransformInfoHttpComposite.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoHttpComposite.jclass); TransformInfoHttpComposite.jinit_1(this, jp1); this }

TransformInfoHttpComposite.jvm_getTransformInfoInterface_0 <- function(this) {
        return(this$transformInfoInterface)
}
JR.defineMethod(TransformInfoHttpComposite.jclass, "jm_getTransformInfoInterface_0", TransformInfoHttpComposite.jvm_getTransformInfoInterface_0)

TransformInfoHttpComposite.jvm_getWeblisketSession_0 <- function(this) {
        return(WeblisketSession.jnew_2(JR.send(this, "jm_getPropertiesHashMap_0"), JR.send(this, "jm_getPageContext_0")))
}
JR.defineMethod(TransformInfoHttpComposite.jclass, "jm_getWeblisketSession_0", TransformInfoHttpComposite.jvm_getWeblisketSession_0)

TransformInfoHttpComposite.jvm_getPageContext_0 <- function(this) {
        return(JR.send(this$transformInfoInterface, "jm_getPageContext_0"))
}
JR.defineMethod(TransformInfoHttpComposite.jclass, "jm_getPageContext_0", TransformInfoHttpComposite.jvm_getPageContext_0)

TransformInfoHttpComposite.jvm_getPropertiesHashMap_0 <- function(this) {
        return(JR.send(this$transformInfoInterface, "jm_getPropertiesHashMap_0"))
}
JR.defineMethod(TransformInfoHttpComposite.jclass, "jm_getPropertiesHashMap_0", TransformInfoHttpComposite.jvm_getPropertiesHashMap_0)



