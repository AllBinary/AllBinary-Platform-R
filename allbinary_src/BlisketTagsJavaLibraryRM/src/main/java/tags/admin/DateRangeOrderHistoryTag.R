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

DateRangeOrderHistoryTag.jclass <- JR.newClass("DateRangeOrderHistoryTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(logUtil = NULL, status = NULL), FALSE)
DateRangeOrderHistoryTag.jclinitDone <- FALSE
DateRangeOrderHistoryTag.jclinit <- function() {
    if (!DateRangeOrderHistoryTag.jclinitDone) {
        DateRangeOrderHistoryTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DateRangeOrderHistoryTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

DateRangeOrderHistoryTag.jinit_0 <- function(this) {
        StoreValidationTransformTag.jinit_0(this)
        DateRangeOrderHistoryTag.jfields(this)
    invisible(this)
}
DateRangeOrderHistoryTag.jnew_0 <- function() { this <- JR.newObject(DateRangeOrderHistoryTag.jclass); DateRangeOrderHistoryTag.jinit_0(this); this }

DateRangeOrderHistoryTag.jvm_setStatus_1 <- function(this, value) {
        this$status <- value
}
JR.defineMethod(DateRangeOrderHistoryTag.jclass, "jm_setStatus_1", DateRangeOrderHistoryTag.jvm_setStatus_1)

DateRangeOrderHistoryTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", "Tag Start", this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            JR.send(this, "jm_setName_1", "Range Order History View")
            JR.send(this, "jm_setObjectFile_1", "views.admin.orderhistory.DateRangeOrderHistoryView")
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    invisible(NULL)
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(DateRangeOrderHistoryTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(DateRangeOrderHistoryTag.jclass, "jm_doStartTag_0", DateRangeOrderHistoryTag.jvm_doStartTag_0)



