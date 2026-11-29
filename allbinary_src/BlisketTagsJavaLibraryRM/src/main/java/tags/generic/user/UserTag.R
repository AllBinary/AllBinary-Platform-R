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

UserTag.jclass <- JR.newClass("UserTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(role = NULL), FALSE)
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
}

UserTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    UserTag.jfields(this)
    invisible(this)
}
UserTag.jnew_0 <- function() { this <- JR.newObject(UserTag.jclass); UserTag.jinit_0(this); this }

UserTag.jvm_setRole_1 <- function(this, value) {
        this$role <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", UserRoleData.jstatic_NAME(), this$role)
}
JR.defineMethod(UserTag.jclass, "jm_setRole_1", UserTag.jvm_setRole_1)

UserTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.concat(JR.str(GLOBALS2.jstatic_EDIT()), JR.str(GLOBALS2.jstatic_EDIT()))) == 0) {
                    JR.send(this, "jm_setName_1", "Edit Session Validation User View - i.e. User Profile Edit")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.user.EditValidationView")
                }
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_NEW()) == 0) {
                    JR.send(this, "jm_setName_1", "New User View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.user.NewUserView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                    JR.send(this, "jm_setName_1", "Add Validation User View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.user.AddValidationUserView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Validation User View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.user.ViewValidationUserView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_EDIT()) == 0) {
                    JR.send(this, "jm_setName_1", "Validation User View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.user.EditValidationUserView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "UPDATE")) == 0) {
                    JR.send(this, "jm_setName_1", "Update Validation User View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.user.UpdateValidationUserView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                    JR.send(this, "jm_setName_1", "Delete Validation User View")
                    JR.send(this, "jm_setObjectFile_1", "views.generic.user.DeleteValidationUserView")
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_BACKUP()) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_RESTORE()) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DROP")) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "CREATE")) == 0) {
                    JR.throw(Exception.jnew_1("View not implemented"))
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(UserTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(UserTag.jclass, "jm_doStartTag_0", UserTag.jvm_doStartTag_0)



