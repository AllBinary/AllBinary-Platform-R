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
# package taghelpers

ViewHelperFactory.jclass <- JR.newClass("ViewHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ViewHelperFactory.jclinitDone <- FALSE
ViewHelperFactory.jclinit <- function() {
    if (!ViewHelperFactory.jclinitDone) {
        ViewHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ViewHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    ViewHelperFactory.jfields(this)
    invisible(this)
}
ViewHelperFactory.jnew_0 <- function() { this <- JR.newObject(ViewHelperFactory.jclass); ViewHelperFactory.jinit_0(this); this }

ViewHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(ViewHelper.jnew_2(hashMap, pageContext))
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
JR.defineMethod(ViewHelperFactory.jclass, "jm_getInstance_2", ViewHelperFactory.jvm_getInstance_2)



