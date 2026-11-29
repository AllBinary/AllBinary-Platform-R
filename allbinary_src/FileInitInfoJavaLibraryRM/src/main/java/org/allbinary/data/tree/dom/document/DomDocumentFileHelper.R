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
# package org.allbinary.data.tree.dom.document

DomDocumentFileHelper.jclass <- JR.newClass("DomDocumentFileHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
DomDocumentFileHelper.jclinitDone <- FALSE
DomDocumentFileHelper.jclinit <- function() {
    if (!DomDocumentFileHelper.jclinitDone) {
        DomDocumentFileHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DomDocumentFileHelper.jfields <- function(this) {
    invisible(NULL)
}

DomDocumentFileHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DomDocumentFileHelper.jfields(this)
    invisible(this)
}
DomDocumentFileHelper.jnew_0 <- function() { this <- JR.newObject(DomDocumentFileHelper.jclass); DomDocumentFileHelper.jinit_0(this); this }

DomDocumentFileHelper.jm_createDocument_1 <- function(xmlFile) {
        jcaught1 <- tryCatch({
            return(DomDocumentHelper.jm_create_1(AbFileInputStream.jm_createFromAbFile_1(xmlFile)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}

DomDocumentFileHelper.jm_save_2 <- function(file, document) {
        dataOutputStream <- NULL
        tryCatch({
            jcaught1 <- tryCatch({
            copyTransformerFactory <- TransformerFactory.jm_newInstance_0()
            copyTransformer <- JR.send(copyTransformerFactory, "jm_newTransformer_0")
            domSource <- DOMSource.jnew_1(document)
            if (JR.send(file, "jm_isFile_0")) {
                JR.send(file, "jm_delete_0")
            }
            JR.send(file, "jm_createNewFile_0")
            dataOutputStream <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", file)
            streamResult <- StreamResult.jnew_1(dataOutputStream)
            JR.send(copyTransformer, "jm_transform_2", domSource, streamResult)
            JR.send(dataOutputStream, "jm_flush_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", dataOutputStream)
        })
}



