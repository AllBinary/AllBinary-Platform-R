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

TransformInfoInterfaceView.jclass <- JR.newClass("TransformInfoInterfaceView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(transformInfoInterface = NULL), FALSE)
TransformInfoInterfaceView.jclinitDone <- FALSE
TransformInfoInterfaceView.jclinit <- function() {
    if (!TransformInfoInterfaceView.jclinitDone) {
        TransformInfoInterfaceView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoInterfaceView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TransformInfoInterfaceView.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    TransformInfoInterfaceView.jfields(this)
        this$transformInfoInterface <- transformInfoInterface
    invisible(this)
}
TransformInfoInterfaceView.jnew_1 <- function(jp1) { this <- JR.newObject(TransformInfoInterfaceView.jclass); TransformInfoInterfaceView.jinit_1(this, jp1); this }

TransformInfoInterfaceView.jvm_toXmlNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createNameValueNodes_3(document, JR.get(TransformInfoData.jm_getInstance_0(), "NAME"), JR.send(this$transformInfoInterface, "jm_toHashMap_0")))
}
JR.defineMethod(TransformInfoInterfaceView.jclass, "jm_toXmlNode_1", TransformInfoInterfaceView.jvm_toXmlNode_1)



