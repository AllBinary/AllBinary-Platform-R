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

RootContextView.jclass <- JR.newClass("RootContextView", function() HttpStoreComponentView.jclass, function() list(TransformTemplateInterface.jclass),
    list(logUtil = NULL), FALSE)
RootContextView.jclinitDone <- FALSE
RootContextView.jclinit <- function() {
    if (!RootContextView.jclinitDone) {
        RootContextView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RootContextView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

RootContextView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        RootContextView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "RootContextView()")
        }
    invisible(this)
}
RootContextView.jnew_1 <- function(jp1) { this <- JR.newObject(RootContextView.jclass); RootContextView.jinit_1(this, jp1); this }

RootContextView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"))), this, "view()")
            }
            viewName <- JR.send(this, "jm_getName_0")
            componentInterface <- JR.send(TransformFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, viewName, JR.send(this, "jm_getTransformInfoInterface_0"))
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
JR.defineMethod(RootContextView.jclass, "jm_view_0", RootContextView.jvm_view_0)

RootContextView.jvm_getName_0 <- function(this) {
        jcaught1 <- tryCatch({
            objectConfig <- NoTemplateTransformInfoObjectConfig.jnew_2(JR.send(this, "jm_getTransformInfoInterface_0"), JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0"), "jm_toXmlDoc_0"))
            componentsVector <- JR.send(objectConfig, "jm_getTransforms_0")
            if (JR.send(componentsVector, "jm_size_0") == 0) {
                JR.throw(Exception.jnew_1("Template View Not Set - No Components"))
            }
            if (JR.send(componentsVector, "jm_size_0") > 1) {
                JR.throw(Exception.jnew_1(JR.concat("To Many Root Template Views: ", JR.str(JR.send(componentsVector, "jm_size_0")))))
            }
            transformInfoInterface <- JR.send(componentsVector, "jm_get_1", 0)
            viewName <- JR.send(transformInfoInterface, "jm_getName_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Root Template With View Name: ", JR.str(viewName)), this, "getName()")
            }
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", viewName)) {
                JR.throw(Exception.jnew_1("Template View Not Set - No View Name"))
            }
            return(viewName)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getName()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RootContextView.jclass, "jm_getName_0", RootContextView.jvm_getName_0)



