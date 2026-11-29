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
# package tags.admin

UserNameOrderHistoryTag.jclass <- JR.newClass("UserNameOrderHistoryTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(status = NULL), FALSE)
UserNameOrderHistoryTag.jclinitDone <- FALSE
UserNameOrderHistoryTag.jclinit <- function() {
    if (!UserNameOrderHistoryTag.jclinitDone) {
        UserNameOrderHistoryTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserNameOrderHistoryTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserNameOrderHistoryTag.jinit_0 <- function(this) {
        StoreValidationTransformTag.jinit_0(this)
        UserNameOrderHistoryTag.jfields(this)
    invisible(this)
}
UserNameOrderHistoryTag.jnew_0 <- function() { this <- JR.newObject(UserNameOrderHistoryTag.jclass); UserNameOrderHistoryTag.jinit_0(this); this }

UserNameOrderHistoryTag.jvm_setStatus_1 <- function(this, value) {
        this$status <- value
}
JR.defineMethod(UserNameOrderHistoryTag.jclass, "jm_setStatus_1", UserNameOrderHistoryTag.jvm_setStatus_1)

UserNameOrderHistoryTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setName_1", "Range Order History View")
            JR.send(this, "jm_setObjectFile_1", "views.admin.orderhistory.UserNameOrderHistoryView")
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    invisible(NULL)
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(UserNameOrderHistoryTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(UserNameOrderHistoryTag.jclass, "jm_doStartTag_0", UserNameOrderHistoryTag.jvm_doStartTag_0)



