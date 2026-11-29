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
# package org.allbinary.business.user.quoterequest

QuoteRequest.jclass <- JR.newClass("QuoteRequest", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, id = NULL, userName = NULL, projectInfo = NULL, userComments = NULL, budget = NULL, timeFrame = NULL, comments = NULL), FALSE)
QuoteRequest.jclinitDone <- FALSE
QuoteRequest.jclinit <- function() {
    if (!QuoteRequest.jclinitDone) {
        QuoteRequest.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

QuoteRequest.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

QuoteRequest.jinit_2 <- function(this, userName, request) {
    JObject.jinit_0(this)
    QuoteRequest.jfields(this)
        quoteRequestData <- QuoteRequestData.jm_getInstance_0()
        this$id <- JR.send(QuoteRequestIdGenerator.jnew_0(), "jm_getNext_0")
        JR.send(this, "jm_setUserName_1", userName)
        JR.send(this, "jm_setProjectInfo_1", JR.send(request, "jm_getParameter_1", JR.get(quoteRequestData, "PROJECT_INFO")))
        JR.send(this, "jm_setUserComments_1", JR.send(request, "jm_getParameter_1", JR.get(quoteRequestData, "CUSTOMER_COMMENTS")))
        JR.send(this, "jm_setBudget_1", JR.send(request, "jm_getParameter_1", JR.get(quoteRequestData, "BUDGET")))
        JR.send(this, "jm_setTimeFrame_1", JR.send(request, "jm_getParameter_1", JR.get(quoteRequestData, "TIMEFRAME")))
        JR.send(this, "jm_setComments_1", JR.send(request, "jm_getParameter_1", JR.get(quoteRequestData, "COMMENTS")))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Created with: ", JR.str(JR.send(this, "jm_toHashMap_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
QuoteRequest.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(QuoteRequest.jclass); QuoteRequest.jinit_2(this, jp1, jp2); this }

QuoteRequest.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    QuoteRequest.jfields(this)
        quoteRequestData <- QuoteRequestData.jm_getInstance_0()
        this$id <- JR.send(hashMap, "jm_get_1", JR.get(quoteRequestData, "ID"))
        JR.send(this, "jm_setUserName_1", JR.send(hashMap, "jm_get_1", UserData.jstatic_USERNAME()))
        JR.send(this, "jm_setProjectInfo_1", JR.send(hashMap, "jm_get_1", JR.get(quoteRequestData, "PROJECT_INFO")))
        JR.send(this, "jm_setUserComments_1", JR.send(hashMap, "jm_get_1", JR.get(quoteRequestData, "CUSTOMER_COMMENTS")))
        JR.send(this, "jm_setBudget_1", JR.send(hashMap, "jm_get_1", JR.get(quoteRequestData, "BUDGET")))
        JR.send(this, "jm_setTimeFrame_1", JR.send(hashMap, "jm_get_1", JR.get(quoteRequestData, "TIMEFRAME")))
        JR.send(this, "jm_setComments_1", JR.send(hashMap, "jm_get_1", JR.get(quoteRequestData, "COMMENTS")))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Created with: ", JR.str(JR.send(this, "jm_toHashMap_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
QuoteRequest.jnew_1 <- function(jp1) { this <- JR.newObject(QuoteRequest.jclass); QuoteRequest.jinit_1(this, jp1); this }

QuoteRequest.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (is.null(this$userName) || JR.length(this$userName) < 4 || JR.length(this$userName) > 250) {
                valid <- FALSE
            }
            if (is.null(this$projectInfo) || JR.length(this$projectInfo) < 0 || JR.length(this$projectInfo) > AbSqlData.jstatic_MAXBLOB()) {
                valid <- FALSE
            }
            if (is.null(this$userComments) || JR.length(this$userComments) < 0 || JR.length(this$userComments) > AbSqlData.jstatic_MAXBLOB()) {
                valid <- FALSE
            }
            if (is.null(this$budget) || JR.length(this$budget) < 0 || JR.length(this$budget) > AbSqlData.jstatic_MAXBLOB()) {
                valid <- FALSE
            }
            if (is.null(this$timeFrame) || JR.length(this$timeFrame) < 0 || JR.length(this$timeFrame) > AbSqlData.jstatic_MAXBLOB()) {
                valid <- FALSE
            }
            if (is.null(this$comments) || JR.length(this$comments) < 0 || JR.length(this$comments) > AbSqlData.jstatic_MAXBLOB()) {
                valid <- FALSE
            }
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequest.jclass, "jm_isValid_0", QuoteRequest.jvm_isValid_0)

QuoteRequest.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (is.null(this$userName) || JR.length(this$userName) < 4 || JR.length(this$userName) > 250) {
                JR.send(stringBuffer, "jm_append_1", "Please enter a User Name with more than 4 characters.<br>")
            }
            if (is.null(this$projectInfo) || JR.length(this$projectInfo) < 0 || JR.length(this$projectInfo) > AbSqlData.jstatic_MAXBLOB()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Please enter Project Info with less than ", JR.str(AbSqlData.jstatic_MAXBLOB()))), " characters.<br>"))
            }
            if (is.null(this$userComments) || JR.length(this$userComments) < 0 || JR.length(this$userComments) > AbSqlData.jstatic_MAXBLOB()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Please enter User Comments with less than ", JR.str(AbSqlData.jstatic_MAXBLOB()))), " characters.<br>"))
            }
            if (is.null(this$budget) || JR.length(this$budget) < 0 || JR.length(this$budget) > AbSqlData.jstatic_MAXBLOB()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Please enter Budget with less than ", JR.str(AbSqlData.jstatic_MAXBLOB()))), " characters.<br>"))
            }
            if (is.null(this$timeFrame) || JR.length(this$timeFrame) < 0 || JR.length(this$timeFrame) > AbSqlData.jstatic_MAXBLOB()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Please enter time frame with less than ", JR.str(AbSqlData.jstatic_MAXBLOB()))), " characters.<br>"))
            }
            if (is.null(this$comments) || JR.length(this$comments) < 0 || JR.length(this$comments) > AbSqlData.jstatic_MAXBLOB()) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Please enter comments with less than ", JR.str(AbSqlData.jstatic_MAXBLOB()))), " characters.<br>"))
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequest.jclass, "jm_validationInfo_0", QuoteRequest.jvm_validationInfo_0)

QuoteRequest.jvm_toVector_0 <- function(this) {
        values <- BasicArrayListD.jnew_0()
        JR.send(values, "jm_add_1", this$id)
        JR.send(values, "jm_add_1", this$userName)
        JR.send(values, "jm_add_1", this$projectInfo)
        JR.send(values, "jm_add_1", this$userComments)
        JR.send(values, "jm_add_1", this$budget)
        JR.send(values, "jm_add_1", this$timeFrame)
        JR.send(values, "jm_add_1", this$comments)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_add_1", time)
        JR.send(values, "jm_add_1", time)
        return(values)
}
JR.defineMethod(QuoteRequest.jclass, "jm_toVector_0", QuoteRequest.jvm_toVector_0)

QuoteRequest.jvm_toHashMap_0 <- function(this) {
        quoteRequestData <- QuoteRequestData.jm_getInstance_0()
        values <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(values, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
        JR.send(values, "jm_put_2", JR.get(quoteRequestData, "PROJECT_INFO"), this$projectInfo)
        JR.send(values, "jm_put_2", JR.get(quoteRequestData, "CUSTOMER_COMMENTS"), this$userComments)
        JR.send(values, "jm_put_2", JR.get(quoteRequestData, "BUDGET"), this$budget)
        JR.send(values, "jm_put_2", JR.get(quoteRequestData, "TIMEFRAME"), this$timeFrame)
        JR.send(values, "jm_put_2", JR.get(quoteRequestData, "COMMENTS"), this$comments)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(values)
}
JR.defineMethod(QuoteRequest.jclass, "jm_toHashMap_0", QuoteRequest.jvm_toHashMap_0)

QuoteRequest.jvm_setUserName_1 <- function(this, value) {
        this$userName <- value
}
JR.defineMethod(QuoteRequest.jclass, "jm_setUserName_1", QuoteRequest.jvm_setUserName_1)

QuoteRequest.jvm_setProjectInfo_1 <- function(this, value) {
        this$projectInfo <- value
}
JR.defineMethod(QuoteRequest.jclass, "jm_setProjectInfo_1", QuoteRequest.jvm_setProjectInfo_1)

QuoteRequest.jvm_setUserComments_1 <- function(this, value) {
        this$userComments <- value
}
JR.defineMethod(QuoteRequest.jclass, "jm_setUserComments_1", QuoteRequest.jvm_setUserComments_1)

QuoteRequest.jvm_setBudget_1 <- function(this, value) {
        this$budget <- value
}
JR.defineMethod(QuoteRequest.jclass, "jm_setBudget_1", QuoteRequest.jvm_setBudget_1)

QuoteRequest.jvm_setTimeFrame_1 <- function(this, value) {
        this$timeFrame <- value
}
JR.defineMethod(QuoteRequest.jclass, "jm_setTimeFrame_1", QuoteRequest.jvm_setTimeFrame_1)

QuoteRequest.jvm_setComments_1 <- function(this, value) {
        this$comments <- value
        stringUtil <- StringUtil.jm_getInstance_0()
        if (is.null(this$comments)) {
            this$comments <- JR.get(stringUtil, "EMPTY_STRING")
        }
}
JR.defineMethod(QuoteRequest.jclass, "jm_setComments_1", QuoteRequest.jvm_setComments_1)

QuoteRequest.jvm_getUserName_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(QuoteRequest.jclass, "jm_getUserName_0", QuoteRequest.jvm_getUserName_0)

QuoteRequest.jvm_getProjectInfo_0 <- function(this) {
        return(this$projectInfo)
}
JR.defineMethod(QuoteRequest.jclass, "jm_getProjectInfo_0", QuoteRequest.jvm_getProjectInfo_0)

QuoteRequest.jvm_getUserComments_0 <- function(this) {
        return(this$userComments)
}
JR.defineMethod(QuoteRequest.jclass, "jm_getUserComments_0", QuoteRequest.jvm_getUserComments_0)

QuoteRequest.jvm_getBudget_0 <- function(this) {
        return(this$budget)
}
JR.defineMethod(QuoteRequest.jclass, "jm_getBudget_0", QuoteRequest.jvm_getBudget_0)

QuoteRequest.jvm_getTimeFrame_0 <- function(this) {
        return(this$timeFrame)
}
JR.defineMethod(QuoteRequest.jclass, "jm_getTimeFrame_0", QuoteRequest.jvm_getTimeFrame_0)

QuoteRequest.jvm_getComments_0 <- function(this) {
        return(this$comments)
}
JR.defineMethod(QuoteRequest.jclass, "jm_getComments_0", QuoteRequest.jvm_getComments_0)



