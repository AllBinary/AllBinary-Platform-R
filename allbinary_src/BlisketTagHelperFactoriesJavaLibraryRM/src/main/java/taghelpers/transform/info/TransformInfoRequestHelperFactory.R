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
# package taghelpers.transform.info

TransformInfoRequestHelperFactory.jclass <- JR.newClass("TransformInfoRequestHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformInfoRequestHelperFactory.jclinitDone <- FALSE
TransformInfoRequestHelperFactory.jclinit <- function() {
    if (!TransformInfoRequestHelperFactory.jclinitDone) {
        TransformInfoRequestHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoRequestHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoRequestHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    TransformInfoRequestHelperFactory.jfields(this)
    invisible(this)
}
TransformInfoRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoRequestHelperFactory.jclass); TransformInfoRequestHelperFactory.jinit_0(this); this }

TransformInfoRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(TransformInfoRequestHelper.jnew_2(hashMap, pageContext))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoRequestHelperFactory.jclass, "jm_getInstance_2", TransformInfoRequestHelperFactory.jvm_getInstance_2)



