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
# package org.allbinary.business.user.username

UserName.jclass <- JR.newClass("UserName", function() JObject.jclass, function() list(),
    list(logUtil = NULL, userName = NULL), FALSE)
UserName.jcell_instance <- NULL
UserName.jclinitDone <- FALSE
UserName.jclinit <- function() {
    if (!UserName.jclinitDone) {
        UserName.jclinitDone <<- TRUE
        UserName.jcell_instance <<- UserName.jnew_0()
    }
    invisible(NULL)
}
UserName.jstatic_instance <- function() { UserName.jclinit(); UserName.jcell_instance }
UserName.jsetstatic_instance <- function(jvalue) { UserName.jclinit(); UserName.jcell_instance <<- jvalue; invisible(jvalue) }

UserName.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

UserName.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserName.jfields(this)
    invisible(this)
}
UserName.jnew_0 <- function() { this <- JR.newObject(UserName.jclass); UserName.jinit_0(this); this }

UserName.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    UserName.jfields(this)
        this$userName <- JR.send(hashMap, "jm_get_1", UserData.jstatic_USERNAME())
    invisible(this)
}
UserName.jnew_1 <- function(jp1) { this <- JR.newObject(UserName.jclass); UserName.jinit_1(this, jp1); this }

UserName.jm_getInstance_0 <- function() {
        return(UserName.jstatic_instance())
}

UserName.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(this, "jm_isValid_1", this$userName))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, "isUserNameValid()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserName.jclass, "jm_isValid_0", UserName.jvm_isValid_0)

UserName.jvm_get_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(UserName.jclass, "jm_get_0", UserName.jvm_get_0)

UserName.jvm_isValid_1 <- function(this, aUserName) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            booleanFactory <- BooleanFactory.jm_getInstance_0()
            valid <- JR.get(booleanFactory, "TRUE_")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VALIDATION"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("UserName: ", JR.str(aUserName)), this, JR.get(commonStrings, "IS_VALID"))
            }
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", aUserName, 5, UserData.jstatic_MAXLEN())) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VALIDATION"))) {
                    JR.send(this$logUtil, "jm_putF_3", "UserName is invalid", this, JR.get(commonStrings, "IS_VALID"))
                }
                valid <- JR.get(booleanFactory, "FALSE_")
            }
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserName.jclass, "jm_isValid_1", UserName.jvm_isValid_1)

UserName.jm_getValidationInfo_1 <- function(aUserName) {
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", aUserName, 5, UserData.jstatic_MAXLEN())) {
            return("Please enter a User Name with more than 5 characters.<br/>")
        }
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}



