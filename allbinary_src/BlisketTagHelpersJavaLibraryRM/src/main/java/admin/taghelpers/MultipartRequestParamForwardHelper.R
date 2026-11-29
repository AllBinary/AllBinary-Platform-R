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
# package admin.taghelpers

MultipartRequestParamForwardHelper.jclass <- JR.newClass("MultipartRequestParamForwardHelper", function() JObject.jclass, function() list(),
    list(logUtil = NULL, pageContext = NULL, requestMapInterface = NULL, page = NULL, command = NULL, paramVector = NULL), FALSE)
MultipartRequestParamForwardHelper.jclinitDone <- FALSE
MultipartRequestParamForwardHelper.jclinit <- function() {
    if (!MultipartRequestParamForwardHelper.jclinitDone) {
        MultipartRequestParamForwardHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipartRequestParamForwardHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MultipartRequestParamForwardHelper.jinit_5 <- function(this, parentHelperTag, page, command, paramVector, pageContext) {
    JObject.jinit_0(this)
    MultipartRequestParamForwardHelper.jfields(this)
        this$pageContext <- pageContext
        this$page <- page
        this$command <- command
        this$paramVector <- paramVector
        this$requestMapInterface <- JR.send(InventoryItemViewParentTagHelper.jm_getInstance_0(), "jm_getRequestMapInterface_1", parentHelperTag)
    invisible(this)
}
MultipartRequestParamForwardHelper.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(MultipartRequestParamForwardHelper.jclass); MultipartRequestParamForwardHelper.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

MultipartRequestParamForwardHelper.jvm_forward_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_shouldForward_0")) {
                params <- JR.send(this, "jm_getParams_0")
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", this$page)
                JR.send(stringBuffer, "jm_append_1", params)
                JR.send(this$pageContext, "jm_forward_1", JR.toString(stringBuffer))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "forward()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipartRequestParamForwardHelper.jclass, "jm_forward_0", MultipartRequestParamForwardHelper.jvm_forward_0)

MultipartRequestParamForwardHelper.jvm_getParams_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        AMP <- JR.get(commonSeps, "AMPERSAND")
        QUESTION <- JR.get(commonSeps, "QUESTION")
        EQUALS <- JR.get(commonSeps, "EQUALS")
        hashMap <- JR.send(this$requestMapInterface, "jm_getRequestHashMap_0")
        stringBuffer <- StringMaker.jnew_0()
        size <- JR.send(this$paramVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            key <- JR.send(this$paramVector, "jm_get_1", index)
            value <- JR.send(hashMap, "jm_get_1", key)
            if (index != 0) {
                JR.send(stringBuffer, "jm_append_1", AMP)
            } else {
                JR.send(stringBuffer, "jm_append_1", QUESTION)
            }
            JR.send(stringBuffer, "jm_append_1", key)
            JR.send(stringBuffer, "jm_append_1", EQUALS)
            JR.send(stringBuffer, "jm_append_1", value)
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(MultipartRequestParamForwardHelper.jclass, "jm_getParams_0", MultipartRequestParamForwardHelper.jvm_getParams_0)

MultipartRequestParamForwardHelper.jvm_shouldForward_0 <- function(this) {
        hashMap <- JR.send(this$requestMapInterface, "jm_getRequestHashMap_0")
        requestCommand <- JR.send(hashMap, "jm_get_1", GLOBALS2.jstatic_ADMINCOMMAND())
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$command) || (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", requestCommand) && JR.compareTo(this$command, requestCommand) == 0)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(MultipartRequestParamForwardHelper.jclass, "jm_shouldForward_0", MultipartRequestParamForwardHelper.jvm_shouldForward_0)



