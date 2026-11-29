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

OrderHistoryHelperFactory.jclass <- JR.newClass("OrderHistoryHelperFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
OrderHistoryHelperFactory.jclinitDone <- FALSE
OrderHistoryHelperFactory.jclinit <- function() {
    if (!OrderHistoryHelperFactory.jclinitDone) {
        OrderHistoryHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHistoryHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

OrderHistoryHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderHistoryHelperFactory.jfields(this)
    invisible(this)
}
OrderHistoryHelperFactory.jnew_0 <- function() { this <- JR.newObject(OrderHistoryHelperFactory.jclass); OrderHistoryHelperFactory.jinit_0(this); this }

OrderHistoryHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(OrderHistoryHelper.jnew_2(hashMap, pageContext))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryHelperFactory.jclass, "jm_getInstance_2", OrderHistoryHelperFactory.jvm_getInstance_2)



