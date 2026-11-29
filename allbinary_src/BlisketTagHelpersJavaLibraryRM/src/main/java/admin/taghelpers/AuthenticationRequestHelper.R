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

AuthenticationRequestHelper.jclass <- JR.newClass("AuthenticationRequestHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL, weblisketSession = NULL, request = NULL), FALSE)
AuthenticationRequestHelper.jclinitDone <- FALSE
AuthenticationRequestHelper.jclinit <- function() {
    if (!AuthenticationRequestHelper.jclinitDone) {
        AuthenticationRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AuthenticationRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AuthenticationRequestHelper.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
AuthenticationRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AuthenticationRequestHelper.jclass); AuthenticationRequestHelper.jinit_2(this, jp1, jp2); this }

AuthenticationRequestHelper.jvm_generateNewPassword_0 <- function(this) {
        if (!is.null(this$weblisketSession) && !is.null(JR.send(this$weblisketSession, "jm_getId_0"))) {
            startIndex <- JR.send(JR.send(this$weblisketSession, "jm_getId_0"), "jm_length_0")
            if (startIndex >= 8) {
                return(JR.send(JR.send(this$weblisketSession, "jm_getId_0"), "jm_substring_1", JR.i32(startIndex - 8)))
            } else {
                JR.throw(Exception.jnew_1("Error Generating New Password"))
            }
        } else {
            JR.throw(Exception.jnew_1("No Session Available For Generating New Password"))
        }
}
JR.defineMethod(AuthenticationRequestHelper.jclass, "jm_generateNewPassword_0", AuthenticationRequestHelper.jvm_generateNewPassword_0)

AuthenticationRequestHelper.jvm_newPassword_0 <- function(this) {
        jcaught1 <- tryCatch({
            userName <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME())
            email <- JR.send(this$request, "jm_getParameter_1", UserData.jstatic_MAINEMAIL())
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Generating New Password For: ", JR.str(userName)), this, "newPassword()")
            }
            userEntityInterface <- UserEntityFactory.jm_getInstance_0()
            userInterface <- JR.send(userEntityInterface, "jm_getUser_1", userName)
            if (JR.send(JR.send(userInterface, "jm_getMainEmail_0"), "jm_compareTo_1", email) != 0) {
                if (!is.null(JR.send(userInterface, "jm_getSecondaryEmail_0")) && JR.send(JR.send(userInterface, "jm_getSecondaryEmail_0"), "jm_compareTo_1", email) != 0) {
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                        JR.send(this$logUtil, "jm_putF_3", "Requested Email Is Not In User Profile", this, "newPassword()")
                    }
                    return(FALSE)
                }
            }
            newPassword <- JR.send(this, "jm_generateNewPassword_0")
            JR.send(userInterface, "jm_setPassword_1", newPassword)
            newPasswordHashMap <- JR.send(userInterface, "jm_toPasswordHashMap_0")
            JR.send(UserEntityFactory.jm_getInstance_0(), "jm_update_2", userName, newPasswordHashMap)
            JR.send(NewPasswordEmail.jnew_3(this$abeClientInformation, userInterface, newPassword), "jm_process_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Generated New Password For: ", JR.str(userName)), this, "newPassword()")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "newPassword()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationRequestHelper.jclass, "jm_newPassword_0", AuthenticationRequestHelper.jvm_newPassword_0)

AuthenticationRequestHelper.jvm_changePassword_0 <- function(this) {
        jcaught1 <- tryCatch({
            userName <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME())
            passwordString <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEPASSWORD())
            newPassword <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD())
            newReenteredPassword <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD())
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Changing Password For User: ", JR.str(userName)), this, "changePassword()")
            }
            password <- Password.jnew_1(newPassword)
            if (!JR.send(JR.send(password, "jm_isValid_0"), "jm_booleanValue_0")) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                    JR.send(this$logUtil, "jm_putF_3", "New Password Is Not Valid", this, "changePassword()")
                }
                return(FALSE)
            }
            if (JR.compareTo(newPassword, newReenteredPassword) != 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                    JR.send(this$logUtil, "jm_putF_3", "New Password Fields Do Not Match", this, "changePassword()")
                }
                return(FALSE)
            }
            sessionPassword <- JR.send(this$weblisketSession, "jm_getPassword_0")
            userEntityInterface <- UserEntityFactory.jm_getInstance_0()
            userInterface <- JR.send(userEntityInterface, "jm_getUser_1", userName)
            login <- JR.send(userEntityInterface, "jm_login_2", userName, passwordString)
            if (JR.compareTo(login, GLOBALS2.jstatic_LOGINSUCCESS()) == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Authentication Successful", this, "changePassword()")
                }
                newPasswordHashMap <- JR.send(password, "jm_toHashMap_1", NULL)
                JR.send(UserEntityFactory.jm_getInstance_0(), "jm_update_2", userName, newPasswordHashMap)
                JR.send(NewPasswordEmail.jnew_3(this$abeClientInformation, userInterface, newPassword), "jm_process_0")
                return(TRUE)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                JR.send(this$logUtil, "jm_putF_3", "Authentication Failed", this, "changePassword()")
            }
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Authentication Failed", this, "changePassword()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationRequestHelper.jclass, "jm_changePassword_0", AuthenticationRequestHelper.jvm_changePassword_0)

AuthenticationRequestHelper.jvm_isRoleValid_3 <- function(this, userName, password, roles) {
        jcaught1 <- tryCatch({
            userEntityInterface <- UserEntityFactory.jm_getInstance_0()
            userInterface <- JR.send(userEntityInterface, "jm_getUser_1", userName)
            if (is.null(JR.send(userInterface, "jm_getRole_0"))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Role is null: ", JR.str(JR.send(userInterface, "jm_getRole_0")))), " Valid Roles: ")), JR.str(JR.toString(roles))), this, "isRoleValid()")
                }
                return(FALSE)
            }
            basicUserRoleArray <- JR.send(roles, "jm_toArray_0")
            size <- JR.alength(basicUserRoleArray)
            {
                index <- 0
                while (index < size) {
                nextRole <- JR.aget(basicUserRoleArray, index)
                if (JR.equals(JR.send(JR.send(userInterface, "jm_getRole_0"), "jm_getBasicUserRole_0"), nextRole)) {
                    JR.send(userInterface, "jm_validateSession_1", this$weblisketSession)
                    JR.send(this$request, "jm_removeAttribute_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME())
                    JR.send(this$request, "jm_removeAttribute_1", WeblisketSessionData.jstatic_REMOVABLEPASSWORD())
                    return(TRUE)
                }
                    index <- JR.i32(index + 1)
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPER"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Role is not valid: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(userInterface, "jm_getRole_0")))
                JR.send(stringBuffer, "jm_append_1", " Valid Roles: ")
                JR.send(stringBuffer, "jm_append_1", JR.toString(roles))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "isRoleValid()")
            }
            return(FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "isRoleValid()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AuthenticationRequestHelper.jclass, "jm_isRoleValid_3", AuthenticationRequestHelper.jvm_isRoleValid_3)



