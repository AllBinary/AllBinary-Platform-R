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

AuthenticationHelperUtil.jclass <- JR.newClass("AuthenticationHelperUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AuthenticationHelperUtil.jcell_instance <- NULL
AuthenticationHelperUtil.jclinitDone <- FALSE
AuthenticationHelperUtil.jclinit <- function() {
    if (!AuthenticationHelperUtil.jclinitDone) {
        AuthenticationHelperUtil.jclinitDone <<- TRUE
        AuthenticationHelperUtil.jcell_instance <<- AuthenticationHelperUtil.jnew_0()
    }
    invisible(NULL)
}
AuthenticationHelperUtil.jstatic_instance <- function() { AuthenticationHelperUtil.jclinit(); AuthenticationHelperUtil.jcell_instance }
AuthenticationHelperUtil.jsetstatic_instance <- function(jvalue) { AuthenticationHelperUtil.jclinit(); AuthenticationHelperUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AuthenticationHelperUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
AuthenticationHelperUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AuthenticationHelperUtil.jfields(this)
    invisible(this)
}
AuthenticationHelperUtil.jnew_0 <- function() { this <- JR.newObject(AuthenticationHelperUtil.jclass); AuthenticationHelperUtil.jinit_0(this); this }

AuthenticationHelperUtil.jm_getInstance_0 <- function() {
        return(AuthenticationHelperUtil.jstatic_instance())
}

AuthenticationHelperUtil.jvm_isAuthorized_2 <- function(this, authenticationHelper, filePath) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(filePath)), this, "isAuthorized()")
        }
        endIndex <- JR.send(HttpRequestUtil.jm_getInstance_0(), "jm_getLastSeparatorIndex_1", filePath)
        fullPath <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(JR.substring(filePath, 0, endIndex))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        downloadFilePermissions <- HttpFilePermissions.jnew_1(fullPath)
        userRoles <- JR.send(downloadFilePermissions, "jm_getUserRoles_0")
        userRole <- JR.send(authenticationHelper, "jm_getRole_0")
        basicUserRole <- JR.send(userRole, "jm_getBasicUserRole_0")
        if (JR.send(userRoles, "jm_contains_1", basicUserRole)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Authorized", this, "isAuthorized()")
            }
            return(TRUE)
        } else {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Not Authorized: ", JR.str(JR.toString(basicUserRole))), this, "isAuthorized()")
            }
            return(FALSE)
        }
}
JR.defineMethod(AuthenticationHelperUtil.jclass, "jm_isAuthorized_2", AuthenticationHelperUtil.jvm_isAuthorized_2)



