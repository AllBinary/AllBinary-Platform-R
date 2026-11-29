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
# package org.allbinary.business.user.password

Password.jclass <- JR.newClass("Password", function() JObject.jclass, function() list(),
    list(logUtil = NULL, password = NULL), FALSE)
Password.jclinitDone <- FALSE
Password.jclinit <- function() {
    if (!Password.jclinitDone) {
        Password.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Password.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

Password.jinit_1 <- function(this, password) {
    JObject.jinit_0(this)
    Password.jfields(this)
        this$password <- password
    invisible(this)
}
Password.jnew_1 <- function(jp1) { this <- JR.newObject(Password.jclass); Password.jinit_1(this, jp1); this }

Password.jvm_set_1 <- function(this, value) {
        this$password <- value
}
JR.defineMethod(Password.jclass, "jm_set_1", Password.jvm_set_1)

Password.jvm_get_0 <- function(this) {
        return(this$password)
}
JR.defineMethod(Password.jclass, "jm_get_0", Password.jvm_get_0)

Password.jvm_isValid_0 <- function(this) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VALIDATION"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Password: ", JR.str(this$password)), this, JR.get(commonStrings, "IS_VALID"))
            }
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", this$password, 6, UserData.jstatic_MAXLEN())) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VALIDATION"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Password is invalid", this, JR.get(commonStrings, "IS_VALID"))
                }
                valid <- FALSE
            }
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VALIDATIONERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", "Password", JR.get(commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(Password.jclass, "jm_isValid_0", Password.jvm_isValid_0)

Password.jvm_getValidationInfo_0 <- function(this) {
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", this$password, 6, UserData.jstatic_MAXLEN())) {
            return("Please enter a Password with more than 6 characters.<br />")
        }
        stringUtil <- StringUtil.jm_getInstance_0()
        return(JR.get(stringUtil, "EMPTY_STRING"))
}
JR.defineMethod(Password.jclass, "jm_getValidationInfo_0", Password.jvm_getValidationInfo_0)

Password.jvm_toVector_1 <- function(this, secret) {
        this$password <- JR.send(StringUtil.jm_getInstance_0(), "jm_getNonNull_1", this$password)
        random <- JR.send(Random.jnew_0(), "jm_nextInt_1", SuperCrypt.jstatic_KEYMAX())
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", JR.toString(random))
        JR.send(vector, "jm_add_1", secret)
        JR.send(vector, "jm_add_1", JR.send(SuperCrypt.jnew_1(random), "jm_encrypt_1", this$password))
        return(vector)
}
JR.defineMethod(Password.jclass, "jm_toVector_1", Password.jvm_toVector_1)

Password.jvm_toHashMap_1 <- function(this, secret) {
        this$password <- JR.send(StringUtil.jm_getInstance_0(), "jm_getNonNull_1", this$password)
        values <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        random <- JR.send(Random.jnew_0(), "jm_nextInt_1", SuperCrypt.jstatic_KEYMAX())
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ENCRYPTION"), JR.toString(random))
        JR.send(values, "jm_put_2", UserData.jstatic_SECRET(), secret)
        JR.send(values, "jm_put_2", UserData.jstatic_PASSWORD(), JR.send(SuperCrypt.jnew_1(random), "jm_encrypt_1", this$password))
        return(values)
}
JR.defineMethod(Password.jclass, "jm_toHashMap_1", Password.jvm_toHashMap_1)



