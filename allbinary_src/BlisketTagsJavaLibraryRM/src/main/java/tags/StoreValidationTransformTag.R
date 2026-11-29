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
# package tags

StoreValidationTransformTag.jclass <- JR.newClass("StoreValidationTransformTag", function() ValidationTransformTag.jclass, function() list(),
    list(logUtil = NULL, storeName = NULL), FALSE)
StoreValidationTransformTag.jclinitDone <- FALSE
StoreValidationTransformTag.jclinit <- function() {
    if (!StoreValidationTransformTag.jclinitDone) {
        StoreValidationTransformTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreValidationTransformTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StoreValidationTransformTag.jinit_0 <- function(this) {
        ValidationTransformTag.jinit_0(this)
        StoreValidationTransformTag.jfields(this)
    invisible(this)
}
StoreValidationTransformTag.jnew_0 <- function() { this <- JR.newObject(StoreValidationTransformTag.jclass); StoreValidationTransformTag.jinit_0(this); this }

StoreValidationTransformTag.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
}
JR.defineMethod(StoreValidationTransformTag.jclass, "jm_setStoreName_1", StoreValidationTransformTag.jvm_setStoreName_1)

StoreValidationTransformTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", "Tag Start", this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            return(JR.sendSuper(StoreValidationTransformTag.jclass, this, "jm_doStartTag_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(ValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreValidationTransformTag.jclass, "jm_doStartTag_0", StoreValidationTransformTag.jvm_doStartTag_0)



