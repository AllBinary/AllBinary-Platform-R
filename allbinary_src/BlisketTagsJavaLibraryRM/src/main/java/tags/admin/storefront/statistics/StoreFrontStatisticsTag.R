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
# package tags.admin.storefront.statistics

StoreFrontStatisticsTag.jclass <- JR.newClass("StoreFrontStatisticsTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
StoreFrontStatisticsTag.jclinitDone <- FALSE
StoreFrontStatisticsTag.jclinit <- function() {
    if (!StoreFrontStatisticsTag.jclinitDone) {
        StoreFrontStatisticsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontStatisticsTag.jfields <- function(this) {
    invisible(NULL)
}

StoreFrontStatisticsTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    StoreFrontStatisticsTag.jfields(this)
    invisible(this)
}
StoreFrontStatisticsTag.jnew_0 <- function() { this <- JR.newObject(StoreFrontStatisticsTag.jclass); StoreFrontStatisticsTag.jinit_0(this); this }

StoreFrontStatisticsTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_VIEW()) == 0) {
                    JR.send(this, "jm_setName_1", "Validation StoreFrontStatistics View")
                    JR.send(this, "jm_setObjectFile_1", "views.admin.storefront.statistics.ValidationStoreFrontStatisticsView")
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No Such View Command: ", JR.str(JR.send(this, "jm_getCommand_0")))))
                }
                return(JR.sendSuper(StoreFrontStatisticsTag.jclass, this, "jm_doStartTag_0"))
            }
            JR.throw(Exception.jnew_1("Command Null"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontStatisticsTag.jclass, "jm_doStartTag_0", StoreFrontStatisticsTag.jvm_doStartTag_0)



