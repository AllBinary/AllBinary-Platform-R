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
# package tags

TransformTag.jclass <- JR.newClass("TransformTag", function() TransformInfoTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformTag.jclinitDone <- FALSE
TransformTag.jclinit <- function() {
    if (!TransformTag.jclinitDone) {
        TransformTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformTag.jinit_0 <- function(this) {
        TransformInfoTag.jinit_1(this, ViewHelperFactory.jnew_0())
        TransformTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
TransformTag.jnew_0 <- function() { this <- JR.newObject(TransformTag.jclass); TransformTag.jinit_0(this); this }

TransformTag.jinit_1 <- function(this, tagHelperFactoryInterface) {
        TransformInfoTag.jinit_1(this, tagHelperFactoryInterface)
        TransformTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
TransformTag.jnew_1 <- function(jp1) { this <- JR.newObject(TransformTag.jclass); TransformTag.jinit_1(this, jp1); this }

TransformTag.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            result <- JR.send(JR.send(JR.className(JR.send(this, "jm_getHelper_0")), "jm_getMethod_2", "view", NULL), "jm_invoke_2", JR.send(this, "jm_getHelper_0"), NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformTag.jclass, "jm_view_0", TransformTag.jvm_view_0)

TransformTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Creating with: \n", JR.str(JR.toString(JR.send(this, "jm_getPropertiesHashMap_0")))), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "ViewTag Start For: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
                JR.send(stringBuffer, "jm_append_1", "\nViewFile: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getObjectFile_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            JR.send(this, "jm_setHelper_0")
            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this, "jm_view_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", "Tag End", this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            return(TransformInfoTag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(TransformInfoTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TransformInfoTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformTag.jclass, "jm_doStartTag_0", TransformTag.jvm_doStartTag_0)



