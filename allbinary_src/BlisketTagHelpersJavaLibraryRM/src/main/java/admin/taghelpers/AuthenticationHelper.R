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

AuthenticationHelper.jclass <- JR.newClass("AuthenticationHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, authenticated = NULL, sessionUserName = NULL, role = NULL, timeout = NULL, attemptsInteger = NULL), FALSE)
AuthenticationHelper.jclinitDone <- FALSE
AuthenticationHelper.jclinit <- function() {
    if (!AuthenticationHelper.jclinitDone) {
        AuthenticationHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AuthenticationHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AuthenticationHelper.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
AuthenticationHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AuthenticationHelper.jclass); AuthenticationHelper.jinit_2(this, jp1, jp2); this }

AuthenticationHelper.jvm_getFormData_0 <- function(this) {
        this$authenticated <- JR.send(this$weblisketSession, "jm_getAuthentication_0")
        this$sessionUserName <- JR.send(this$weblisketSession, "jm_getUserName_0")
        this$role <- JR.send(this$weblisketSession, "jm_getRole_0")
        this$attemptsInteger <- JR.send(this$weblisketSession, "jm_getAttempts_0")
        this$timeout <- JR.send(this$weblisketSession, "jm_getTimeout_0")
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_getFormData_0", AuthenticationHelper.jvm_getFormData_0)

AuthenticationHelper.jvm_invalidateSession_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$weblisketSession, "jm_clear_0")
            return(TagSupport.jstatic_EVAL_BODY_INCLUDE())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATIONERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "invalidateSession()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_invalidateSession_0", AuthenticationHelper.jvm_invalidateSession_0)

AuthenticationHelper.jvm_isSessionOld_0 <- function(this) {
        if (!is.null(this$role)) {
            timeCreated <- JR.send(this$weblisketSession, "jm_getCreationTime_0")
            sessionTimout <- JR.send(this$role, "jm_getSessionTimeout_0")
            calendar <- Calendar.jm_getInstance_0()
            timeFirst <- JR.i64(JR.send(calendar, "jm_getTimeInMillis_0") - sessionTimout)
            if (timeFirst > timeCreated) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "Session Is Old - Timeout: ")
                    JR.send(stringBuffer, "jm_appendlong_1", sessionTimout)
                    JR.send(stringBuffer, "jm_append_1", " Eval: ")
                    JR.send(stringBuffer, "jm_appendlong_1", timeFirst)
                    JR.send(stringBuffer, "jm_append_1", " > ")
                    JR.send(stringBuffer, "jm_appendlong_1", timeCreated)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "isSessionOld()")
                }
                return(TRUE)
            }
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                JR.send(this$logUtil, "jm_putF_3", "Role Is Not In Session", this, "isSessionOld()")
            }
        }
        return(JR.send(this, "jm_isRarelyUsedSession_0"))
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_isSessionOld_0", AuthenticationHelper.jvm_isSessionOld_0)

AuthenticationHelper.jvm_isRarelyUsedSession_0 <- function(this) {
        if (!is.null(this$role)) {
            timeCreated <- JR.send(this$weblisketSession, "jm_getCreationTime_0")
            lastAccess <- JR.send(this$weblisketSession, "jm_getLastAccessedTime_0")
            inactivityAllowed <- JR.send(this$role, "jm_getSessionInactivityTimeout_0")
            calendar <- Calendar.jm_getInstance_0()
            timeFirst <- JR.i64(JR.send(calendar, "jm_getTimeInMillis_0") - lastAccess)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Session Is Rarely Used - Timeout: ")
                JR.send(stringBuffer, "jm_appendlong_1", lastAccess)
                JR.send(stringBuffer, "jm_append_1", " Eval: ")
                JR.send(stringBuffer, "jm_appendlong_1", timeFirst)
                JR.send(stringBuffer, "jm_append_1", " > ")
                JR.send(stringBuffer, "jm_appendlong_1", inactivityAllowed)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "isRarelyUsedSession()")
            }
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                JR.send(this$logUtil, "jm_putF_3", "Role Is Not In Session", this, "isRarelyUsedSession()")
            }
        }
        return(FALSE)
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_isRarelyUsedSession_0", AuthenticationHelper.jvm_isRarelyUsedSession_0)

AuthenticationHelper.jvm_validRole_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Trying New login<p/>")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set valid role"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATIONERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "validRole()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_validRole_0", AuthenticationHelper.jvm_validRole_0)

AuthenticationHelper.jvm_invalidRole_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$weblisketSession, "jm_setAuthenticated_1", FALSE)
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Sorry your username and password is invalid on this page. ")
            JR.send(stringBuffer, "jm_append_1", "Trying New login<p/>")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set role invalid"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATIONERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "invalidRole()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_invalidRole_0", AuthenticationHelper.jvm_invalidRole_0)

AuthenticationHelper.jvm_isAuthenticated_0 <- function(this) {
        if (JR.send(BooleanUtil.jm_getInstance_0(), "jm_getFromString_1", this$authenticated)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_isAuthenticated_0", AuthenticationHelper.jvm_isAuthenticated_0)

AuthenticationHelper.jvm_isAuthenticationSessionValid_1 <- function(this, roles) {
        jcaught1 <- tryCatch({
            if (!is.null(this$role)) {
                if (JR.send(this, "jm_isAuthenticated_0")) {
                    if (!is.null(this$sessionUserName)) {
                        basicUserRole <- JR.send(this$role, "jm_getBasicUserRole_0")
                        basicUserRoleArray <- JR.send(roles, "jm_toArray_0")
                        size <- JR.alength(basicUserRoleArray)
                        {
                            index <- 0
                            while (index < size) {
                            mustBeOfRole <- JR.aget(basicUserRoleArray, index)
                            if (JR.equals(basicUserRole, mustBeOfRole)) {
                                if (JR.equals(basicUserRole, JR.get(UserRoleFactory.jm_getInstance_0(), "CUSTOMER"))) {
                                    userEntityInterface <- UserEntityFactory.jm_getInstance_0()
                                    userInterface <- JR.send(userEntityInterface, "jm_getUser_1", this$sessionUserName)
                                    if (!JR.send(JR.send(userInterface, "jm_isSessionValid_0"), "jm_booleanValue_0")) {
                                        return(FALSE)
                                    }
                                }
                                return(TRUE)
                            }
                                index <- JR.i32(index + 1)
                            }
                        }
                    }
                    return(FALSE)
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Role Is Not In Session", this, "isAuthenticationSessionValid()")
                }
            }
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATIONERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isAuthenticatedSessionValid()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_isAuthenticationSessionValid_1", AuthenticationHelper.jvm_isAuthenticationSessionValid_1)

AuthenticationHelper.jvm_nextAttempt_0 <- function(this) {
        if (!is.null(this$attemptsInteger) && JR.send(this$attemptsInteger, "jm_intValue_0") > 0) {
            JR.send(this$weblisketSession, "jm_setAttempts_1", JR.i32(JR.send(this$attemptsInteger, "jm_intValue_0") + 1))
        } else {
            JR.send(this$weblisketSession, "jm_setAttempts_1", 1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_nextAttempt_0", AuthenticationHelper.jvm_nextAttempt_0)

AuthenticationHelper.jvm_processIfNewLogin_2 <- function(this, userName, password) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATIONERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Starting: ", JR.str(userName)), this, "processIfNewLogin()")
            }
            if (!is.null(userName) && JR.compareTo(userName, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) != 0 && !is.null(password) && JR.compareTo(password, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) != 0) {
                login <- NULL
                userEntityInterface <- UserEntityFactory.jm_getInstance_0()
                login <- JR.send(userEntityInterface, "jm_login_2", userName, password)
                if (JR.compareTo(login, GLOBALS2.jstatic_LOGINSUCCESS()) == 0) {
                    userInterface <- JR.send(userEntityInterface, "jm_getUser_1", userName)
                    if (JR.send(JR.send(userInterface, "jm_isSessionValid_0"), "jm_booleanValue_0")) {
                        JR.send(this$weblisketSession, "jm_setAttempts_1", 0)
                        return(TRUE)
                    }
                }
                JR.send(this, "jm_nextAttempt_0")
                return(FALSE)
            }
            JR.send(this, "jm_nextAttempt_0")
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATIONERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processIfNewLogin()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_processIfNewLogin_2", AuthenticationHelper.jvm_processIfNewLogin_2)

AuthenticationHelper.jvm_processInvalidation_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(BooleanUtil.jm_getInstance_0(), "jm_getFromString_1", this$timeout)) {
                JR.send(this, "jm_invalidateSession_0")
                return(TRUE)
            }
            {
                JR.send(this$weblisketSession, "jm_setTimeout_1", JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_STRING"))
                return(FALSE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATIONERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processInvalidation()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_processInvalidation_0", AuthenticationHelper.jvm_processInvalidation_0)

AuthenticationHelper.jvm_outputSessionInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            calendar <- Calendar.jm_getInstance_0()
            timeCreated <- JR.send(this$weblisketSession, "jm_getCreationTime_0")
            stringBuffer <- StringMaker.jnew_0()
            lastAccess <- JR.send(this$weblisketSession, "jm_getLastAccessedTime_0")
            JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Time Since Last Access: ", JR.str((JR.i64(JR.send(calendar, "jm_getTimeInMillis_0") - lastAccess))))), "<br/>\n"))
            if (!is.null(this$role)) {
                JR.send(stringBuffer, "jm_append_1", "Auth: ")
                JR.send(stringBuffer, "jm_append_1", this$authenticated)
                JR.send(stringBuffer, "jm_append_1", " UserName: ")
                JR.send(stringBuffer, "jm_append_1", this$sessionUserName)
                JR.send(stringBuffer, "jm_append_1", " Role: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(this$role))
                JR.send(stringBuffer, "jm_append_1", "<br/>\n")
                JR.send(stringBuffer, "jm_append_1", "Time Left: ")
                JR.send(stringBuffer, "jm_appendlong_1", (JR.i64(JR.send(this$role, "jm_getSessionTimeout_0") - (JR.i64(JR.send(calendar, "jm_getTimeInMillis_0") - timeCreated)))))
                JR.send(stringBuffer, "jm_append_1", "<br/>\n")
                JR.send(stringBuffer, "jm_append_1", "Inactivity Time Allowed: ")
                JR.send(stringBuffer, "jm_appendlong_1", JR.send(this$role, "jm_getSessionTimeout_0"))
                JR.send(stringBuffer, "jm_append_1", "<br/>\n")
                JR.send(stringBuffer, "jm_append_1", "Inactivity Time Allowed: ")
                JR.send(stringBuffer, "jm_appendlong_1", JR.send(this$role, "jm_getSessionInactivityTimeout_0"))
                JR.send(stringBuffer, "jm_append_1", "<br/>\n")
            } else {
                JR.send(stringBuffer, "jm_append_1", "Role Is Not Set<br/>\n")
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return("Error")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_outputSessionInfo_0", AuthenticationHelper.jvm_outputSessionInfo_0)

AuthenticationHelper.jvm_getRole_0 <- function(this) {
        return(this$role)
}
JR.defineMethod(AuthenticationHelper.jclass, "jm_getRole_0", AuthenticationHelper.jvm_getRole_0)



