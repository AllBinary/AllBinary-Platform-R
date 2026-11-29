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
# package tags.generic.order

OrderTag.jclass <- JR.newClass("OrderTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
OrderTag.jclinitDone <- FALSE
OrderTag.jclinit <- function() {
    if (!OrderTag.jclinitDone) {
        OrderTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderTag.jfields <- function(this) {
    invisible(NULL)
}

OrderTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    OrderTag.jfields(this)
    invisible(this)
}
OrderTag.jnew_0 <- function() { this <- JR.newObject(OrderTag.jclass); OrderTag.jinit_0(this); this }

OrderTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setName_1", "Basic Order View")
            JR.send(this, "jm_setObjectFile_1", "views.generic.order.ValidationView")
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    invisible(NULL)
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(OrderTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(OrderTag.jclass, "jm_doStartTag_0", OrderTag.jvm_doStartTag_0)



