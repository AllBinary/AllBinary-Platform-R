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

#TWB - Am I missing the correct Quote Request? Probably not
QuoteRequestHelper.jclass <- JR.newClass("QuoteRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, storeFrontInterface = NULL, quoteRequest = NULL), FALSE)
QuoteRequestHelper.jclinitDone <- FALSE
QuoteRequestHelper.jclinit <- function() {
    if (!QuoteRequestHelper.jclinitDone) {
        QuoteRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

QuoteRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

QuoteRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    QuoteRequestHelper.jfields(this)
        request <- JR.send(pageContext, "jm_getRequest_0")
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        this$quoteRequest <- QuoteRequest.jnew_2(JR.send(this$weblisketSession, "jm_getUserName_0"), request)
        storeName <- JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!is.null(storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        }
    invisible(this)
}
QuoteRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(QuoteRequestHelper.jclass); QuoteRequestHelper.jinit_2(this, jp1, jp2); this }

QuoteRequestHelper.jvm_isValid_0 <- function(this) {
        return(JR.send(this$quoteRequest, "jm_isValid_0"))
}
JR.defineMethod(QuoteRequestHelper.jclass, "jm_isValid_0", QuoteRequestHelper.jvm_isValid_0)

QuoteRequestHelper.jvm_validationInfo_0 <- function(this) {
        return(JR.send(this$quoteRequest, "jm_validationInfo_0"))
}
JR.defineMethod(QuoteRequestHelper.jclass, "jm_validationInfo_0", QuoteRequestHelper.jvm_validationInfo_0)

QuoteRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            values <- JR.send(this$quoteRequest, "jm_toVector_0")
            JR.send(JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0"), "jm_insert_1", values)
            success <- "New QuoteRequest Successfully added to the QuoteRequest Table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "add()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add QuoteRequest"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "add()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequestHelper.jclass, "jm_insert_0", QuoteRequestHelper.jvm_insert_0)

QuoteRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            values <- JR.send(this$quoteRequest, "jm_toHashMap_0")
            JR.send(JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0"), "jm_update_2", JR.send(this$quoteRequest, "jm_getUserName_0"), values)
            success <- "New QuoteRequest Successfully updated"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to update QuoteRequest"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequestHelper.jclass, "jm_update_0", QuoteRequestHelper.jvm_update_0)

QuoteRequestHelper.jvm_delete_0 <- function(this) {
        return(JR.get(this$commonStrings, "NOT_IMPLEMENTED"))
}
JR.defineMethod(QuoteRequestHelper.jclass, "jm_delete_0", QuoteRequestHelper.jvm_delete_0)



