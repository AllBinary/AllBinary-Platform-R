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

FileAuthenticationTag.jclass <- JR.newClass("FileAuthenticationTag", function() CustomTagSupport.jclass, function() list(),
    list(logUtil = NULL, attemptsInteger = NULL, weblisketSession = NULL, request = NULL, command = NULL, userName = NULL, password = NULL, newPassword = NULL, authenticated = NULL, sessionUserName = NULL, role = NULL, timeout = NULL, roles = NULL), FALSE)
FileAuthenticationTag.jclinitDone <- FALSE
FileAuthenticationTag.jclinit <- function() {
    if (!FileAuthenticationTag.jclinitDone) {
        FileAuthenticationTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FileAuthenticationTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

FileAuthenticationTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    FileAuthenticationTag.jfields(this)
    invisible(this)
}
FileAuthenticationTag.jnew_0 <- function() { this <- JR.newObject(FileAuthenticationTag.jclass); FileAuthenticationTag.jinit_0(this); this }

FileAuthenticationTag.jvm_setCommand_1 <- function(this, command) {
        this$command <- command
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_setCommand_1", FileAuthenticationTag.jvm_setCommand_1)

FileAuthenticationTag.jvm_setUserName_1 <- function(this, userName) {
        this$userName <- userName
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_setUserName_1", FileAuthenticationTag.jvm_setUserName_1)

FileAuthenticationTag.jvm_setPassword_1 <- function(this, value) {
        this$password <- value
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_setPassword_1", FileAuthenticationTag.jvm_setPassword_1)

FileAuthenticationTag.jvm_setNewPassword_1 <- function(this, value) {
        this$newPassword <- value
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_setNewPassword_1", FileAuthenticationTag.jvm_setNewPassword_1)

FileAuthenticationTag.jvm_setRoles_1 <- function(this, values) {
        this$roles <- values
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_setRoles_1", FileAuthenticationTag.jvm_setRoles_1)

FileAuthenticationTag.jvm_makeSessionValid_2 <- function(this, storedRole, userName) {
        JR.send(this$weblisketSession, "jm_setAuthenticated_0")
        JR.send(this$weblisketSession, "jm_setRole_1", storedRole)
        JR.send(this$weblisketSession, "jm_setUserName_1", userName)
        JR.send(this$request, "jm_removeAttribute_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME())
        JR.send(this$request, "jm_removeAttribute_1", WeblisketSessionData.jstatic_REMOVABLEPASSWORD())
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_makeSessionValid_2", FileAuthenticationTag.jvm_makeSessionValid_2)

FileAuthenticationTag.jvm_getFormData_0 <- function(this) {
        this$authenticated <- JR.send(this$weblisketSession, "jm_getAuthentication_0")
        this$sessionUserName <- JR.send(this$weblisketSession, "jm_getUserName_0")
        this$role <- JR.send(this$weblisketSession, "jm_getRole_0")
        this$attemptsInteger <- JR.send(this$weblisketSession, "jm_getAttempts_0")
        this$timeout <- JR.send(this$weblisketSession, "jm_getTimeout_0")
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_getFormData_0", FileAuthenticationTag.jvm_getFormData_0)

FileAuthenticationTag.jvm_nextAttempt_0 <- function(this) {
        if (!is.null(this$attemptsInteger) && JR.send(this$attemptsInteger, "jm_intValue_0") > 0) {
            JR.send(this$weblisketSession, "jm_setAttempts_1", JR.i32(JR.send(this$attemptsInteger, "jm_intValue_0") + 1))
        } else {
            JR.send(this$weblisketSession, "jm_setAttempts_1", 1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_nextAttempt_0", FileAuthenticationTag.jvm_nextAttempt_0)

FileAuthenticationTag.jvm_changePassword_0 <- function(this) {
        jcaught1 <- tryCatch({
            userName <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME())
            password <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEPASSWORD())
            newPassword <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD())
            newReenteredPassword <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD())
            if (JR.compareTo(newPassword, newReenteredPassword) != 0) {
                return(FALSE)
            }
            installerInfo <- InstallerInfo.jnew_0()
            if (JR.send(installerInfo, "jm_isValid_2", userName, password)) {
                JR.send(installerInfo, "jm_setPassword_1", newPassword)
                JR.send(installerInfo, "jm_write_0")
                JR.send(this$weblisketSession, "jm_setUserName_1", userName)
                JR.send(this$weblisketSession, "jm_setPassword_1", newPassword)
                return(TRUE)
            }
            return(FALSE)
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
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_changePassword_0", FileAuthenticationTag.jvm_changePassword_0)

FileAuthenticationTag.jvm_invalidateSession_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$weblisketSession, "jm_clear_0")
            return(JR.send(TagSupport.jstatic_EVAL_BODY_INCLUDE(), "jm_intValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "invalidateSession()", e)
            }
            return(TagSupport.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_invalidateSession_0", FileAuthenticationTag.jvm_invalidateSession_0)

FileAuthenticationTag.jvm_isSessionOld_0 <- function(this) {
        jcaught1 <- tryCatch({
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
                    return(JR.send(TRUE, "jm_booleanValue_0"))
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Role Is Not In Session", this, "isSessionOld()")
                }
            }
            return(JR.send(JR.send(this, "jm_isRarelyUsedSession_0"), "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isSessionOld()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_isSessionOld_0", FileAuthenticationTag.jvm_isSessionOld_0)

FileAuthenticationTag.jvm_isRarelyUsedSession_0 <- function(this) {
        if (!is.null(this$role)) {
            timeCreated <- JR.send(this$weblisketSession, "jm_getCreationTime_0")
            lastAccess <- JR.send(this$weblisketSession, "jm_getLastAccessedTime_0")
            timePassed <- JR.send(this$role, "jm_getSessionInactivityTimeout_0")
            calendar <- Calendar.jm_getInstance_0()
            timeFirst <- JR.i64(JR.send(calendar, "jm_getTimeInMillis_0") - lastAccess)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Session Is Rarely Used - Timeout: ")
                JR.send(stringBuffer, "jm_appendlong_1", lastAccess)
                JR.send(stringBuffer, "jm_append_1", " Eval: ")
                JR.send(stringBuffer, "jm_appendlong_1", timeFirst)
                JR.send(stringBuffer, "jm_append_1", " > ")
                JR.send(stringBuffer, "jm_appendlong_1", timePassed)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "isRarelyUsedSession()")
            }
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "AUTHENTICATION"))) {
                JR.send(this$logUtil, "jm_putF_3", "Role Is Not In Session", this, "isRarelyUsedSession()")
            }
        }
        return(FALSE)
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_isRarelyUsedSession_0", FileAuthenticationTag.jvm_isRarelyUsedSession_0)

FileAuthenticationTag.jvm_isRoleValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_makeSessionValid_2", JR.get(BasicUserRoleFactory.jm_getInstance_0(), "INSTALLER"), this$userName)
            return(JR.send(TRUE, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isRoleValid()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_isRoleValid_0", FileAuthenticationTag.jvm_isRoleValid_0)

FileAuthenticationTag.jvm_validRole_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Trying New login<p>")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set valid role"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "validRole()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_validRole_0", FileAuthenticationTag.jvm_validRole_0)

FileAuthenticationTag.jvm_invalidRole_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$weblisketSession, "jm_setAuthenticated_1", FALSE)
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Sorry your username and password is invalid on this page.")
            JR.send(stringBuffer, "jm_append_1", "Trying New login<p>")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set role invalid"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "invalidRole()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_invalidRole_0", FileAuthenticationTag.jvm_invalidRole_0)

FileAuthenticationTag.jvm_isAuthenticationSessionValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(BooleanUtil.jm_getInstance_0(), "jm_getFromString_1", this$authenticated)) {
                size <- JR.send(this$roles, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    mustBeOfRole <- JR.send(this$roles, "jm_get_1", index)
                    if (!is.null(this$sessionUserName) && JR.equals(this$role, mustBeOfRole)) {
                        return(JR.send(TRUE, "jm_booleanValue_0"))
                    }
                        index <- JR.i32(index + 1)
                    }
                }
                return(JR.send(FALSE, "jm_booleanValue_0"))
            }
            return(JR.send(FALSE, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isAuthenticationSessionValid()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_isAuthenticationSessionValid_0", FileAuthenticationTag.jvm_isAuthenticationSessionValid_0)

FileAuthenticationTag.jvm_processIfNewLogin_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Starting for User: ", JR.str(this$userName))), " Attempt: ")), JR.str(JR.send(this$weblisketSession, "jm_getAttempts_0"))), this, "processIfNewLogin()")
            }
            if (!is.null(this$userName) && JR.compareTo(this$userName, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) != 0 && !is.null(this$password) && JR.compareTo(this$password, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) != 0) {
                login <- NULL
                installerInfo <- InstallerInfo.jnew_0()
                if (JR.send(installerInfo, "jm_isValid_2", this$userName, this$password)) {
                    login <- GLOBALS2.jstatic_LOGINSUCCESS()
                } else {
                    login <- GLOBALS2.jstatic_LOGINFAILED()
                }
                if (JR.compareTo(login, GLOBALS2.jstatic_LOGINSUCCESS()) == 0) {
                    JR.send(this$weblisketSession, "jm_setAttempts_1", 0)
                    return(JR.send(TRUE, "jm_booleanValue_0"))
                }
                JR.send(this, "jm_nextAttempt_0")
                return(JR.send(FALSE, "jm_booleanValue_0"))
            }
            JR.send(this, "jm_nextAttempt_0")
            return(JR.send(FALSE, "jm_booleanValue_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processIfNewLogin()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_processIfNewLogin_0", FileAuthenticationTag.jvm_processIfNewLogin_0)

FileAuthenticationTag.jvm_processInvalidation_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(BooleanUtil.jm_getInstance_0(), "jm_getFromString_1", this$timeout)) {
                JR.send(this, "jm_invalidateSession_0")
                return(JR.send(TRUE, "jm_booleanValue_0"))
            }
            {
                JR.send(this$weblisketSession, "jm_setTimeout_1", JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_STRING"))
                return(JR.send(FALSE, "jm_booleanValue_0"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isSetToInvalidate()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(FileAuthenticationTag.jclass, "jm_processInvalidation_0", FileAuthenticationTag.jvm_processInvalidation_0)

FileAuthenticationTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringUtil <- StringUtil.jm_getInstance_0()
            this$request <- JR.send(this$pageContext, "jm_getRequest_0")
            this$weblisketSession <- BasicWeblisketSession.jnew_1(this$pageContext)
            JR.send(this, "jm_getFormData_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", "Started", this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            if (!is.null(this$command)) {
                if (JR.compareTo(this$command, GLOBALS2.jstatic_CHANGEPASSWORD()) == 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Change Password", this, JR.get(this$tagStrings, "DO_START_TAG"))
                    }
                    if (!JR.send(this, "jm_changePassword_0")) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "Password Change Attempt Failed.<p>")
                        return(CustomTagSupport.jstatic_EVAL_BODY_INCLUDE())
                    } else {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "Password Changed Successfully.<p>")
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
                        if (!is.null(this$userName) && JR.compareTo(this$userName, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) != 0 && !is.null(this$password) && JR.compareTo(this$password, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) != 0) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", "Sorry your username and/or password is invalid.<p>")
                        }
                    }
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                        stringBuffer <- StringMaker.jnew_0()
                        JR.send(stringBuffer, "jm_append_1", "Major authentication error - userName: ")
                        JR.send(stringBuffer, "jm_append_1", this$userName)
                        JR.send(stringBuffer, "jm_append_1", " Password: ")
                        JR.send(stringBuffer, "jm_append_1", this$password)
                        JR.send(stringBuffer, "jm_append_1", " Command: ")
                        JR.send(stringBuffer, "jm_append_1", this$command)
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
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
JR.defineMethod(FileAuthenticationTag.jclass, "jm_doStartTag_0", FileAuthenticationTag.jvm_doStartTag_0)



