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
# package views.business.context

OverrideObjectConfigRootContextView.jclass <- JR.newClass("OverrideObjectConfigRootContextView", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL), FALSE)
OverrideObjectConfigRootContextView.jclinitDone <- FALSE
OverrideObjectConfigRootContextView.jclinit <- function() {
    if (!OverrideObjectConfigRootContextView.jclinitDone) {
        OverrideObjectConfigRootContextView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OverrideObjectConfigRootContextView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

OverrideObjectConfigRootContextView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        OverrideObjectConfigRootContextView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "OverrideObjectRootContextView()")
        }
    invisible(this)
}
OverrideObjectConfigRootContextView.jnew_1 <- function(jp1) { this <- JR.newObject(OverrideObjectConfigRootContextView.jclass); OverrideObjectConfigRootContextView.jinit_1(this, jp1); this }

OverrideObjectConfigRootContextView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"))), this, "view()")
            }
            rootTransformInfoInterface <- TransformInfoHttp.jnew_1(JR.send(this, "jm_getTransformInfoInterface_0"))
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
            nameStart <- JR.toString(stringBuffer)
            if (JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"), "jm_indexOf_1", GeneratorTransformInfoData.jstatic_NAME()) > 0) {
                JR.send(rootTransformInfoInterface, "jm_setName_1", JR.concat(JR.str(nameStart), JR.str(GeneratorTransformInfoData.jstatic_NAME())))
            } else if (JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"), "jm_indexOf_1", RootTransformInfoData.jstatic_NAME()) > 0) {
                JR.send(rootTransformInfoInterface, "jm_setName_1", JR.concat(JR.str(nameStart), JR.str(RootTransformInfoData.jstatic_NAME())))
            } else {
                JR.throw(Exception.jnew_1("Override Currently Not Supported"))
            }
            overrideObjectConfigDocument <- JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0"), "jm_toXmlDoc_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Retrieved OverrideObjectConfig: ", JR.str(XmlDocumentHelper.jm_toString_1(overrideObjectConfigDocument))), this, "view()")
            }
            transformFactory <- TransformFactory.jm_getInstance_0()
            rootComponentInterface <- JR.send(transformFactory, "jm_getInstance_3", this$abeClientInformation, JR.send(rootTransformInfoInterface, "jm_getName_0"), rootTransformInfoInterface)
            transformTemplateInterface <- rootComponentInterface
            componentInterface <- JR.send(transformFactory, "jm_getInstance_3", this$abeClientInformation, JR.send(transformTemplateInterface, "jm_getName_0"), JR.send(rootComponentInterface, "jm_getTransformInfoInterface_0"))
            transformInfoObjectConfigInterface <- JR.send(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, JR.send(componentInterface, "jm_getTransformInfoInterface_0"), overrideObjectConfigDocument)
            JR.send(JR.send(componentInterface, "jm_getTransformInfoInterface_0"), "jm_setObjectConfigInterface_1", transformInfoObjectConfigInterface)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Set OverrideObjectConfig: ", JR.str(JR.toString(JR.send(JR.send(componentInterface, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0")))), this, "view()")
            }
            return(JR.send(componentInterface, "jm_view_0"))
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
JR.defineMethod(OverrideObjectConfigRootContextView.jclass, "jm_view_0", OverrideObjectConfigRootContextView.jvm_view_0)



