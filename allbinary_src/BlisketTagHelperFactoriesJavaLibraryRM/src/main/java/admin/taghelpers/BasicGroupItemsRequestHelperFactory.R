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
# package admin.taghelpers

BasicGroupItemsRequestHelperFactory.jclass <- JR.newClass("BasicGroupItemsRequestHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicGroupItemsRequestHelperFactory.jclinitDone <- FALSE
BasicGroupItemsRequestHelperFactory.jclinit <- function() {
    if (!BasicGroupItemsRequestHelperFactory.jclinitDone) {
        BasicGroupItemsRequestHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGroupItemsRequestHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicGroupItemsRequestHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    BasicGroupItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
BasicGroupItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasicGroupItemsRequestHelperFactory.jclass); BasicGroupItemsRequestHelperFactory.jinit_0(this); this }

BasicGroupItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(BasicGroupItemsRequestHelper.jnew_2(hashMap, pageContext))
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
JR.defineMethod(BasicGroupItemsRequestHelperFactory.jclass, "jm_getInstance_2", BasicGroupItemsRequestHelperFactory.jvm_getInstance_2)



