# Generated Code Do Not Modify
# package org.apache.commons.fileupload

FileItemUtil.jclass <- JR.newClass("FileItemUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, DEFAULT_CHARSET = NULL), FALSE)
FileItemUtil.jcell_instance <- NULL
FileItemUtil.jclinitDone <- FALSE
FileItemUtil.jclinit <- function() {
    if (!FileItemUtil.jclinitDone) {
        FileItemUtil.jclinitDone <<- TRUE
        FileItemUtil.jcell_instance <<- FileItemUtil.jnew_0()
    }
    invisible(NULL)
}
FileItemUtil.jstatic_instance <- function() { FileItemUtil.jclinit(); FileItemUtil.jcell_instance }
FileItemUtil.jsetstatic_instance <- function(jvalue) { FileItemUtil.jclinit(); FileItemUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FileItemUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$DEFAULT_CHARSET <- "ISO-8859-1"
    invisible(NULL)
}
FileItemUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileItemUtil.jfields(this)
    invisible(this)
}
FileItemUtil.jnew_0 <- function() { this <- JR.newObject(FileItemUtil.jclass); FileItemUtil.jinit_0(this); this }

FileItemUtil.jm_getInstance_0 <- function() {
        return(FileItemUtil.jstatic_instance())
}

FileItemUtil.jvm_getString_1 <- function(this, jp1) {
}
JR.defineMethod(FileItemUtil.jclass, "jm_getString_1", FileItemUtil.jvm_getString_1)

FileItemUtil.jvm_getBytes_1 <- function(this, fileItem) {
        streamUtil <- StreamUtil.jm_getInstance_0()
        inputStream <- NULL
        outputStream <- NULL
        tryCatch({
            {
            inputStream <- JR.send(fileItem, "jm_openStream_0")
            outputStream <- ByteArrayOutputStream.jnew_0()
            if (JR.send(fileItem, "jm_isFormField_0")) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("FileItemStream FieldName: ", JR.str(JR.send(fileItem, "jm_getFieldName_0"))), this, "write()")
            } else {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Uploaded File FieldName: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(fileItem, "jm_getFieldName_0"))
                JR.send(stringBuffer, "jm_append_1", " name = ")
                JR.send(stringBuffer, "jm_append_1", JR.send(fileItem, "jm_getName_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "write()")
            }
            outputStream <- JR.send(streamUtil, "jm_get_3", inputStream, outputStream, JR.newArray(0, 16384))
            return(JR.send(outputStream, "jm_toByteArray_0"))
        }
        }, finally = {
            JR.send(streamUtil, "jm_close_1", outputStream)
            JR.send(streamUtil, "jm_close_1", inputStream)
        })
}
JR.defineMethod(FileItemUtil.jclass, "jm_getBytes_1", FileItemUtil.jvm_getBytes_1)

FileItemUtil.jvm_write_2 <- function(this, fileItem, file) {
        JR.send(fileItem, "jm_write_1", AbFileNativeUtil.jm_get_1(file))
}
JR.defineMethod(FileItemUtil.jclass, "jm_write_2", FileItemUtil.jvm_write_2)



