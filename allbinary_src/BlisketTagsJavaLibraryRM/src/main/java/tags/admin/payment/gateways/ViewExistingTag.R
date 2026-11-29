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
# package tags.admin.payment.gateways

ViewExistingTag.jclass <- JR.newClass("ViewExistingTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
ViewExistingTag.jclinitDone <- FALSE
ViewExistingTag.jclinit <- function() {
    if (!ViewExistingTag.jclinitDone) {
        ViewExistingTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewExistingTag.jfields <- function(this) {
    invisible(NULL)
}

ViewExistingTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    ViewExistingTag.jfields(this)
    invisible(this)
}
ViewExistingTag.jnew_0 <- function() { this <- JR.newObject(ViewExistingTag.jclass); ViewExistingTag.jinit_0(this); this }

ViewExistingTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Validation User View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.payment.gateways.SelectExistingValidationView")
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(ViewExistingTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(ViewExistingTag.jclass, "jm_doStartTag_0", ViewExistingTag.jvm_doStartTag_0)



