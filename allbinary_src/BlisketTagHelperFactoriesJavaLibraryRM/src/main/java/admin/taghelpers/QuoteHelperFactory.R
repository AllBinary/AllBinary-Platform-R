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

QuoteHelperFactory.jclass <- JR.newClass("QuoteHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
QuoteHelperFactory.jclinitDone <- FALSE
QuoteHelperFactory.jclinit <- function() {
    if (!QuoteHelperFactory.jclinitDone) {
        QuoteHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

QuoteHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

QuoteHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    QuoteHelperFactory.jfields(this)
    invisible(this)
}
QuoteHelperFactory.jnew_0 <- function() { this <- JR.newObject(QuoteHelperFactory.jclass); QuoteHelperFactory.jinit_0(this); this }

QuoteHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(QuoteHelper.jnew_2(hashMap, pageContext))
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
JR.defineMethod(QuoteHelperFactory.jclass, "jm_getInstance_2", QuoteHelperFactory.jvm_getInstance_2)



