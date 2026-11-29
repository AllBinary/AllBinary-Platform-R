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
# package tags.generic.user

UsersTag.jclass <- JR.newClass("UsersTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(role = NULL), FALSE)
UsersTag.jclinitDone <- FALSE
UsersTag.jclinit <- function() {
    if (!UsersTag.jclinitDone) {
        UsersTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UsersTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UsersTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    UsersTag.jfields(this)
    invisible(this)
}
UsersTag.jnew_0 <- function() { this <- JR.newObject(UsersTag.jclass); UsersTag.jinit_0(this); this }

UsersTag.jvm_setRole_1 <- function(this, value) {
        this$role <- value
}
JR.defineMethod(UsersTag.jclass, "jm_setRole_1", UsersTag.jvm_setRole_1)

UsersTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setName_1", "Generic Users View")
            JR.send(this, "jm_setObjectFile_1", "views.generic.user.UsersValidationView")
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", UserRoleData.jstatic_NAME(), this$role)
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    invisible(NULL)
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(UsersTag.jclass, this, "jm_doStartTag_0"))
            }
            JR.throw(Exception.jnew_1("Command Null"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UsersTag.jclass, "jm_doStartTag_0", UsersTag.jvm_doStartTag_0)



