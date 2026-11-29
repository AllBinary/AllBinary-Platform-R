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

UserTag.jclass <- JR.newClass("UserTag", function() TableTag.jclass, function() list(),
    list(role = NULL, enable = NULL), FALSE)
UserTag.jclinitDone <- FALSE
UserTag.jclinit <- function() {
    if (!UserTag.jclinitDone) {
        UserTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UserTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    UserTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", UserHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", UserHelperFactory.jnew_0())
    invisible(this)
}
UserTag.jnew_0 <- function() { this <- JR.newObject(UserTag.jclass); UserTag.jinit_0(this); this }

UserTag.jvm_setRole_1 <- function(this, value) {
        this$role <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", UserRoleData.jstatic_NAME(), this$role)
}
JR.defineMethod(UserTag.jclass, "jm_setRole_1", UserTag.jvm_setRole_1)

UserTag.jvm_setEnable_1 <- function(this, value) {
        this$enable <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ENABLE"), this$enable)
}
JR.defineMethod(UserTag.jclass, "jm_setEnable_1", UserTag.jvm_setEnable_1)

UserTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                return(JR.sendSuper(UserTag.jclass, this, "jm_doStartTag_0"))
            }
            return(TableTag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserTag.jclass, "jm_doStartTag_0", UserTag.jvm_doStartTag_0)



