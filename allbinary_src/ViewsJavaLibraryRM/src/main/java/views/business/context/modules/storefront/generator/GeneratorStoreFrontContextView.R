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
# package views.business.context.modules.storefront.generator

GeneratorStoreFrontContextView.jclass <- JR.newClass("GeneratorStoreFrontContextView", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL), FALSE)
GeneratorStoreFrontContextView.jclinitDone <- FALSE
GeneratorStoreFrontContextView.jclinit <- function() {
    if (!GeneratorStoreFrontContextView.jclinitDone) {
        GeneratorStoreFrontContextView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeneratorStoreFrontContextView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

GeneratorStoreFrontContextView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        GeneratorStoreFrontContextView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
GeneratorStoreFrontContextView.jnew_1 <- function(jp1) { this <- JR.newObject(GeneratorStoreFrontContextView.jclass); GeneratorStoreFrontContextView.jinit_1(this, jp1); this }

GeneratorStoreFrontContextView.jvm_view_1 <- function(this, group) {
        result <- JR.send(TransformsGeneratorUtil.jm_getInstance_0(), "jm_generateComponentsFromObjectConfig_3", this$abeClientInformation, JR.send(this, "jm_getTransformInfoInterface_0"), group)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPEXTRAOUTPUT"))) {
            return(result)
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}
JR.defineMethod(GeneratorStoreFrontContextView.jclass, "jm_view_1", GeneratorStoreFrontContextView.jvm_view_1)

GeneratorStoreFrontContextView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(this, "jm_view_1", JR.get(TransformInfosData.jm_getInstance_0(), "ALL")))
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
JR.defineMethod(GeneratorStoreFrontContextView.jclass, "jm_view_0", GeneratorStoreFrontContextView.jvm_view_0)



