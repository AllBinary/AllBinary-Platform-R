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

MultipartRequestParamForwardTag.jclass <- JR.newClass("MultipartRequestParamForwardTag", function() CustomTagSupport.jclass, function() list(),
    list(page = NULL, command = NULL, paramVector = NULL), FALSE)
MultipartRequestParamForwardTag.jclinitDone <- FALSE
MultipartRequestParamForwardTag.jclinit <- function() {
    if (!MultipartRequestParamForwardTag.jclinitDone) {
        MultipartRequestParamForwardTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipartRequestParamForwardTag.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}
MultipartRequestParamForwardTag.jinit_0 <- function(this) {
    CustomTagSupport.jinit_0(this)
    MultipartRequestParamForwardTag.jfields(this)
    invisible(this)
}
MultipartRequestParamForwardTag.jnew_0 <- function() { this <- JR.newObject(MultipartRequestParamForwardTag.jclass); MultipartRequestParamForwardTag.jinit_0(this); this }

MultipartRequestParamForwardTag.jvm_setPage_1 <- function(this, page) {
        this$page <- page
}
JR.defineMethod(MultipartRequestParamForwardTag.jclass, "jm_setPage_1", MultipartRequestParamForwardTag.jvm_setPage_1)

MultipartRequestParamForwardTag.jvm_setCommand_1 <- function(this, command) {
        this$command <- command
}
JR.defineMethod(MultipartRequestParamForwardTag.jclass, "jm_setCommand_1", MultipartRequestParamForwardTag.jvm_setCommand_1)

MultipartRequestParamForwardTag.jvm_setParamVector_1 <- function(this, paramVector) {
        this$paramVector <- paramVector
}
JR.defineMethod(MultipartRequestParamForwardTag.jclass, "jm_setParamVector_1", MultipartRequestParamForwardTag.jvm_setParamVector_1)

MultipartRequestParamForwardTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            parentTag <- JR.send(this, "jm_getParent_0")
            JR.send(ParentInventoryTagHelper.jm_getInstance_0(), "jm_isValid_2", this, parentTag)
            hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(hashMap, "jm_put_2", AbTagData.jstatic_PARENT(), parentTag)
            multipartRequestParamForwardHelper <- MultipartRequestParamForwardHelper.jnew_5(parentTag, this$page, this$command, this$paramVector, this$pageContext)
            JR.send(multipartRequestParamForwardHelper, "jm_forward_0")
            return(Tag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(Tag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(Tag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipartRequestParamForwardTag.jclass, "jm_doStartTag_0", MultipartRequestParamForwardTag.jvm_doStartTag_0)



