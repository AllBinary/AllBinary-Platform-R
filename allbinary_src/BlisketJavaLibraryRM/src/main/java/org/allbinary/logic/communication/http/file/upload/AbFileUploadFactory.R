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
# package org.allbinary.logic.communication.http.file.upload

AbFileUploadFactory.jclass <- JR.newClass("AbFileUploadFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AbFileUploadFactory.jcell_instance <- NULL
AbFileUploadFactory.jclinitDone <- FALSE
AbFileUploadFactory.jclinit <- function() {
    if (!AbFileUploadFactory.jclinitDone) {
        AbFileUploadFactory.jclinitDone <<- TRUE
        AbFileUploadFactory.jcell_instance <<- AbFileUploadFactory.jnew_0()
    }
    invisible(NULL)
}
AbFileUploadFactory.jstatic_instance <- function() { AbFileUploadFactory.jclinit(); AbFileUploadFactory.jcell_instance }
AbFileUploadFactory.jsetstatic_instance <- function(jvalue) { AbFileUploadFactory.jclinit(); AbFileUploadFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AbFileUploadFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AbFileUploadFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbFileUploadFactory.jfields(this)
    invisible(this)
}
AbFileUploadFactory.jnew_0 <- function() { this <- JR.newObject(AbFileUploadFactory.jclass); AbFileUploadFactory.jinit_0(this); this }

AbFileUploadFactory.jm_getInstance_0 <- function() {
        return(AbFileUploadFactory.jstatic_instance())
}

AbFileUploadFactory.jvm_getFileItemStreamList_1 <- function(this, httpServletRequest) {
        jcaught1 <- tryCatch({
            fileUpload <- AbFileUpload.jnew_1(AbFileItemFactory.jnew_0())
            iterator <- JR.send(fileUpload, "jm_getItemIterator_1", httpServletRequest)
            items <- ArrayList.jnew_0()
            while (JR.send(iterator, "jm_hasNext_0")) {
                fileItemStream <- JR.send(iterator, "jm_next_0")
                HttpFileUploadUtil.jm_log_1(fileItemStream)
                fileItem <- AbFileItem.jnew_3(JR.send(fileItemStream, "jm_getName_0"), JR.send(fileItemStream, "jm_getFieldName_0"), JR.send(FileItemUtil.jm_getInstance_0(), "jm_getBytes_1", fileItemStream))
                JR.send(items, "jm_add_1", fileItem)
            }
            return(items)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "get()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbFileUploadFactory.jclass, "jm_getFileItemStreamList_1", AbFileUploadFactory.jvm_getFileItemStreamList_1)

AbFileUploadFactory.jvm_getFileItemList_1 <- function(this, httpServletRequest) {
        jcaught1 <- tryCatch({
            abFileUpload <- AbFileUpload.jnew_1(AbFileItemFactory.jnew_0())
            return(JR.send(abFileUpload, "jm_parseRequest_1", httpServletRequest))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "get()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbFileUploadFactory.jclass, "jm_getFileItemList_1", AbFileUploadFactory.jvm_getFileItemList_1)



