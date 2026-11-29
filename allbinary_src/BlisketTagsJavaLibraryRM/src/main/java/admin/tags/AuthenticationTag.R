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
# package admin.tags

AuthenticationTag.jclass <- JR.newClass("AuthenticationTag", function() CustomTagSupport.jclass, function() list(),
    list(logUtil = NULL, command = NULL, userName = NULL, password = NULL, newPassword = NULL, roles = NULL, propertiesHashMap = NULL), FALSE)
AuthenticationTag.jclinitDone <- FALSE
AuthenticationTag.jclinit <- function() {
    if (!AuthenticationTag.jclinitDone) {
        AuthenticationTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AuthenticationTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AuthenticationTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    AuthenticationTag.jfields(this)
        stringUtil <- StringUtil.jm_getInstance_0()
        this$userName <- JR.get(stringUtil, "EMPTY_STRING")
        this$password <- JR.get(stringUtil, "EMPTY_STRING")
    invisible(this)
}
AuthenticationTag.jnew_0 <- function() { this <- JR.newObject(AuthenticationTag.jclass); AuthenticationTag.jinit_0(this); this }

AuthenticationTag.jvm_setCommand_1 <- function(this, command) {
        this$command <- command
}
JR.defineMethod(AuthenticationTag.jclass, "jm_setCommand_1", AuthenticationTag.jvm_setCommand_1)

AuthenticationTag.jvm_setUserName_1 <- function(this, userName) {
        this$userName <- userName
}
JR.defineMethod(AuthenticationTag.jclass, "jm_setUserName_1", AuthenticationTag.jvm_setUserName_1)

AuthenticationTag.jvm_setPassword_1 <- function(this, value) {
        this$password <- value
}
JR.defineMethod(AuthenticationTag.jclass, "jm_setPassword_1", AuthenticationTag.jvm_setPassword_1)

AuthenticationTag.jvm_setNewPassword_1 <- function(this, value) {
        this$newPassword <- value
}
JR.defineMethod(AuthenticationTag.jclass, "jm_setNewPassword_1", AuthenticationTag.jvm_setNewPassword_1)

AuthenticationTag.jvm_setRoles_1 <- function(this, values) {
        this$roles <- values
}
JR.defineMethod(AuthenticationTag.jclass, "jm_setRoles_1", AuthenticationTag.jvm_setRoles_1)

AuthenticationTag.jvm_changePassword_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationRequestHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "changePassword", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "changePassword()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_changePassword_0", AuthenticationTag.jvm_changePassword_0)

AuthenticationTag.jvm_newPassword_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationRequestHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "newPassword", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(result, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "newPassword()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_newPassword_0", AuthenticationTag.jvm_newPassword_0)

AuthenticationTag.jvm_invalidateSession_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "invalidateSession", NULL)
            resultInteger <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(resultInteger, "jm_intValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "invalidateSession()", e)
            }
            return(TagSupport.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_invalidateSession_0", AuthenticationTag.jvm_invalidateSession_0)

AuthenticationTag.jvm_isSessionOld_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "isSessionOld", NULL)
            resultBoolean <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(resultBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isSessionOld()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_isSessionOld_0", AuthenticationTag.jvm_isSessionOld_0)

AuthenticationTag.jvm_isRoleValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationRequestHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            methodParams <- JR.arrayOf(list(), JR.className(this$userName), JR.className(this$password), JR.className(this$roles))
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "isRoleValid", methodParams)
            methodArgs <- JR.arrayOf(list(), this$userName, this$password, this$roles)
            resultBoolean <- JR.send(method, "jm_invoke_2", anyType, methodArgs)
            return(JR.send(resultBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isRoleValid()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_isRoleValid_0", AuthenticationTag.jvm_isRoleValid_0)

AuthenticationTag.jvm_validRole_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "validRole", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set valid role"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "validRole()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_validRole_0", AuthenticationTag.jvm_validRole_0)

AuthenticationTag.jvm_invalidRole_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "invalidRole", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set role invalid"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "invalidRole()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_invalidRole_0", AuthenticationTag.jvm_invalidRole_0)

AuthenticationTag.jvm_isAuthenticationSessionValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            methodParams <- JR.arrayOf(list(), JR.className(this$roles))
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "isAuthenticationSessionValid", methodParams)
            methodArgs <- JR.arrayOf(list(), this$roles)
            resultBoolean <- JR.send(method, "jm_invoke_2", anyType, methodArgs)
            return(JR.send(resultBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isAuthenticationSessionValid()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_isAuthenticationSessionValid_0", AuthenticationTag.jvm_isAuthenticationSessionValid_0)

AuthenticationTag.jvm_processIfNewLogin_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            helperClass <- JR.className(anyType)
            methodParams <- JR.arrayOf(list(), JR.className(this$userName), JR.className(this$password))
            method <- JR.send(helperClass, "jm_getMethod_2", "processIfNewLogin", methodParams)
            methodArgs <- JR.arrayOf(list(), this$userName, this$password)
            resultBoolean <- JR.send(method, "jm_invoke_2", anyType, methodArgs)
            return(JR.send(resultBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processIfNewLogin()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_processIfNewLogin_0", AuthenticationTag.jvm_processIfNewLogin_0)

AuthenticationTag.jvm_processInvalidation_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(AuthenticationHelperFactory.jnew_0(), "jm_getInstance_2", this$propertiesHashMap, this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "processInvalidation", NULL)
            resultBoolean <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(JR.send(resultBoolean, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isSetToInvalidate()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_processInvalidation_0", AuthenticationTag.jvm_processInvalidation_0)

AuthenticationTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringUtil <- StringUtil.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                request <- JR.send(this$pageContext, "jm_getRequest_0")
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", " Request URI: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(request, "jm_getRequestURI_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            if (!is.null(this$command)) {
                this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
                if (JR.compareTo(this$command, GLOBALS2.jstatic_NEWPASSWORD()) == 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                        JR.send(this$logUtil, "jm_putF_3", "New Password", this, JR.get(this$tagStrings, "DO_START_TAG"))
                    }
                    if (!JR.send(this, "jm_newPassword_0")) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "New Password Request Failed.<p/>")
                        return(CustomTagSupport.jstatic_EVAL_BODY_INCLUDE())
                    } else {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "New Password Was Sent.<p/>")
                        return(CustomTagSupport.jstatic_SKIP_BODY())
                    }
                } else if (JR.compareTo(this$command, GLOBALS2.jstatic_CHANGEPASSWORD()) == 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Change Password", this, JR.get(this$tagStrings, "DO_START_TAG"))
                    }
                    if (!JR.send(this, "jm_changePassword_0")) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "Password Change Attempt Failed.<p/>")
                        return(CustomTagSupport.jstatic_EVAL_BODY_INCLUDE())
                    } else {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "Password Changed Successfully.<p/>")
                        return(CustomTagSupport.jstatic_SKIP_BODY())
                    }
                } else if (JR.compareTo(this$command, WeblisketSessionData.jstatic_INVALIDATESESSION()) == 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                        JR.send(this$logUtil, "jm_putF_3", "INVALIDATESESSION", this, JR.get(this$tagStrings, "DO_START_TAG"))
                    }
                    return(JR.send(this, "jm_invalidateSession_0"))
                } else {
                    if (JR.send(this, "jm_isSessionOld_0")) {
                        if (JR.send(this, "jm_processInvalidation_0")) {
                            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                                JR.send(this$logUtil, "jm_putF_3", "Processing Invalidation", this, JR.get(this$tagStrings, "DO_START_TAG"))
                            }
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "Please login again.<p>")
                            if (JR.compareTo(this$command, GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()) == 0) {
                                return(TagSupport.jstatic_SKIP_BODY())
                            } else {
                                return(TagSupport.jstatic_EVAL_BODY_INCLUDE())
                            }
                        } else {
                            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                                JR.send(this$logUtil, "jm_putF_3", "Preparing session for invalidation", this, JR.get(this$tagStrings, "DO_START_TAG"))
                            }
                            if (JR.compareTo(this$command, GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()) == 0) {
                                return(TagSupport.jstatic_SKIP_BODY())
                            } else {
                                return(TagSupport.jstatic_EVAL_BODY_INCLUDE())
                            }
                        }
                    }
                    if ((is.null(this$userName) || JR.compareTo(this$userName, JR.get(stringUtil, "EMPTY_STRING")) == 0) && (is.null(this$password) || JR.compareTo(this$password, JR.get(stringUtil, "EMPTY_STRING")) == 0) && !is.null(this$roles) && JR.send(this, "jm_isAuthenticationSessionValid_0")) {
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                            JR.send(this$logUtil, "jm_putF_3", "Authenticated session is valid", this, JR.get(this$tagStrings, "DO_START_TAG"))
                        }
                        if (JR.compareTo(this$command, GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()) == 0) {
                            return(TagSupport.jstatic_EVAL_BODY_INCLUDE())
                        } else {
                            return(TagSupport.jstatic_SKIP_BODY())
                        }
                    }
                    if (!is.null(this$userName) && !is.null(this$password) && JR.send(this, "jm_processIfNewLogin_0")) {
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                            JR.send(this$logUtil, "jm_putF_3", "Processing new login.", this, JR.get(this$tagStrings, "DO_START_TAG"))
                        }
                        if (JR.send(this, "jm_isRoleValid_0")) {
                            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                                JR.send(this$logUtil, "jm_putF_3", "Role is valid - Processing new login", this, JR.get(this$tagStrings, "DO_START_TAG"))
                            }
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this, "jm_validRole_0"))
                            if (JR.compareTo(this$command, GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()) == 0) {
                                return(CustomTagSupport.jstatic_EVAL_BODY_INCLUDE())
                            } else {
                                return(CustomTagSupport.jstatic_SKIP_BODY())
                            }
                        } else {
                            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                                JR.send(this$logUtil, "jm_putF_3", "Role is not valid - Processing new login", this, JR.get(this$tagStrings, "DO_START_TAG"))
                            }
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this, "jm_invalidRole_0"))
                            if (JR.compareTo(this$command, GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()) == 0) {
                                return(CustomTagSupport.jstatic_SKIP_BODY())
                            } else {
                                return(CustomTagSupport.jstatic_EVAL_BODY_INCLUDE())
                            }
                        }
                    } else {
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                            JR.send(this$logUtil, "jm_putF_3", "Invalid Login", this, JR.get(this$tagStrings, "DO_START_TAG"))
                        }
                        if (!is.null(this$userName) && JR.compareTo(this$userName, JR.get(stringUtil, "EMPTY_STRING")) != 0 && !is.null(this$password) && JR.compareTo(this$password, JR.get(stringUtil, "EMPTY_STRING")) != 0) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "Sorry your username and/or password is invalid.<p/>")
                        }
                    }
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Major authentication error - userName: "), "jm_append_1", this$userName), "jm_append_1", " Password: "), "jm_append_1", this$password), "jm_append_1", " Command: "), "jm_append_1", this$command)), this, JR.get(this$tagStrings, "DO_START_TAG"))
                    }
                    if (JR.compareTo(this$command, GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED()) == 0) {
                        return(TagSupport.jstatic_SKIP_BODY())
                    } else {
                        return(TagSupport.jstatic_EVAL_BODY_INCLUDE())
                    }
                }
            }
            return(CustomTagSupport.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(CustomTagSupport.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(CustomTagSupport.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationTag.jclass, "jm_doStartTag_0", AuthenticationTag.jvm_doStartTag_0)



