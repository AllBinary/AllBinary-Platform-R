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
# package org.allbinary.business.installer

DeleteCloud.jclass <- JR.newClass("DeleteCloud", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
DeleteCloud.jclinitDone <- FALSE
DeleteCloud.jclinit <- function() {
    if (!DeleteCloud.jclinitDone) {
        DeleteCloud.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DeleteCloud.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

DeleteCloud.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DeleteCloud.jfields(this)
    invisible(this)
}
DeleteCloud.jnew_0 <- function() { this <- JR.newObject(DeleteCloud.jclass); DeleteCloud.jinit_0(this); this }

DeleteCloud.jvm_delete_3 <- function(this, prePath, current, total) {
        jcaught1 <- tryCatch({
            if (JR.send(AbIOSystem.jm_getInstance_0(), "jm_isType_1", "com.vobject.appengine.java.io")) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getWebappPath_0())
                JR.send(stringBuffer, "jm_append_1", prePath)
                path <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
                file <- AbFile.jm_createAbFileFromAbPath_1(path)
                fileBasicArrayList <- JR.send(Directory.jm_getInstance_0(), "jm_search_2", file, TRUE)
                size <- JR.send(fileBasicArrayList, "jm_size_0")
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", "Searched: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(path, "jm_toFileSystemString_0"))
                JR.send(stringBuffer, "jm_append_1", " BasicArrayList: ")
                JR.send(stringBuffer, "jm_appendint_1", size)
                portion <- JR.i32(JR.idiv(size, total) + 1)
                start <- JR.imul(portion, current)
                end <- JR.i32(start + portion)
                if (end > size) {
                    end <- size
                }
                JR.send(stringBuffer, "jm_append_1", " Section: ")
                JR.send(stringBuffer, "jm_appendint_1", start)
                JR.send(stringBuffer, "jm_append_1", " - ")
                JR.send(stringBuffer, "jm_appendint_1", end)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "initialize()")
                nextFile <- NULL
                {
                    index <- start
                    while (index < end) {
                    nextFile <- JR.send(fileBasicArrayList, "jm_get_1", index)
                    jcaught2 <- tryCatch({
                        if (JR.send(JR.send(nextFile, "jm_getPath_0"), "jm_indexOf_1", JR.get(FileUploadData.jm_getInstance_0(), "FILE")) < 0) {
                            JR.send(nextFile, "jm_delete_0")
                        }
                        NULL
                    }, error = function(jerror) JR.caught(jerror))
                    if (!is.null(jcaught2)) {
                        if (JR.instanceOf(jcaught2, Exception.jclass)) {
                            e <- jcaught2
                        invisible(NULL)
                        } else JR.throw(jcaught2)
                    }
                        index <- JR.i32(index + 1)
                    }
                }
                JR.send(this$logUtil, "jm_putF_3", "Deleted Files From Cloud", this, "initialize()")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Unable to copy installer files into cloud", this, "initialize()", e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DeleteCloud.jclass, "jm_delete_3", DeleteCloud.jvm_delete_3)



