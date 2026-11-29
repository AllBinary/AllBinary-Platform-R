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

PreviewGeneratorStoreFrontContextView.jclass <- JR.newClass("PreviewGeneratorStoreFrontContextView", function() GeneratorStoreFrontContextView.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PreviewGeneratorStoreFrontContextView.jclinitDone <- FALSE
PreviewGeneratorStoreFrontContextView.jclinit <- function() {
    if (!PreviewGeneratorStoreFrontContextView.jclinitDone) {
        PreviewGeneratorStoreFrontContextView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreviewGeneratorStoreFrontContextView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PreviewGeneratorStoreFrontContextView.jinit_1 <- function(this, transformInfoInterface) {
        GeneratorStoreFrontContextView.jinit_1(this, transformInfoInterface)
        PreviewGeneratorStoreFrontContextView.jfields(this)
    invisible(this)
}
PreviewGeneratorStoreFrontContextView.jnew_1 <- function(jp1) { this <- JR.newObject(PreviewGeneratorStoreFrontContextView.jclass); PreviewGeneratorStoreFrontContextView.jinit_1(this, jp1); this }

PreviewGeneratorStoreFrontContextView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
            JR.send(JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "PARTIAL"), JR.concat(JR.str(JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), JR.str(JR.get(TransformInfosData.jm_getInstance_0(), "PREVIEW"))))
            return(JR.send(this, "jm_view_1", JR.get(TransformInfosData.jm_getInstance_0(), "PREVIEW")))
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
JR.defineMethod(PreviewGeneratorStoreFrontContextView.jclass, "jm_view_0", PreviewGeneratorStoreFrontContextView.jvm_view_0)



