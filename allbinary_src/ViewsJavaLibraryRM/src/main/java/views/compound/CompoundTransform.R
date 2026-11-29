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
# package views.compound

CompoundTransform.jclass <- JR.newClass("CompoundTransform", function() AbTransformer.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL), FALSE)
CompoundTransform.jclinitDone <- FALSE
CompoundTransform.jclinit <- function() {
    if (!CompoundTransform.jclinitDone) {
        CompoundTransform.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundTransform.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
}

CompoundTransform.jinit_1 <- function(this, transformInfoInterface) {
        AbTransformer.jinit_1(this, transformInfoInterface)
        CompoundTransform.jfields(this)
        JR.send(this, "jm_setURIResolver_1", StoreUriResolver.jnew_2(JR.send(this, "jm_getTransformInfoInterface_0"), JR.send(this, "jm_getURIResolver_0")))
        objectConfig <- CompoundContextTransformInfoObjectConfig.jnew_3(this$abeClientInformation, JR.send(this, "jm_getTransformInfoInterface_0"), JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0"), "jm_toXmlDoc_0"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("\nObjectConfig: \n", JR.str(JR.toString(objectConfig))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        templateInputStream <- JR.send(objectConfig, "jm_createInputStream_0")
        JR.send(this, "jm_setInputStream_1", templateInputStream)
    invisible(this)
}
CompoundTransform.jnew_1 <- function(jp1) { this <- JR.newObject(CompoundTransform.jclass); CompoundTransform.jinit_1(this, jp1); this }



