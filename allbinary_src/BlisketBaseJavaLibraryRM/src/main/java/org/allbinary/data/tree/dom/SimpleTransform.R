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
# package org.allbinary.data.tree.dom

SimpleTransform.jclass <- JR.newClass("SimpleTransform", function() JObject.jclass, function() list(),
    list(xsltFilePath = NULL, dataFilePath = NULL), FALSE)
SimpleTransform.jclinitDone <- FALSE
SimpleTransform.jclinit <- function() {
    if (!SimpleTransform.jclinitDone) {
        SimpleTransform.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleTransform.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SimpleTransform.jinit_2 <- function(this, xsltFilePath, dataFilePath) {
    JObject.jinit_0(this)
    SimpleTransform.jfields(this)
        this$xsltFilePath <- xsltFilePath
        this$dataFilePath <- dataFilePath
    invisible(this)
}
SimpleTransform.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimpleTransform.jclass); SimpleTransform.jinit_2(this, jp1, jp2); this }

SimpleTransform.jvm_transform_0 <- function(this) {
        inputStream <- AbFileLocalInputStream.jnew_1(AbFile.jm_createAbFileFromAbPath_1(this$xsltFilePath))
        document <- DomDocumentHelper.jm_create_1(AbFileLocalInputStream.jnew_1(AbFile.jm_createAbFileFromAbPath_1(this$dataFilePath)))
        result <- JR.send(XslHelper.jm_getInstance_0(), "jm_translate_2", StreamSource.jnew_1(inputStream), StreamSource.jnew_1(StringBufferInputStream.jnew_1(XmlDocumentHelper.jm_toString_1(document))))
        return(result)
}
JR.defineMethod(SimpleTransform.jclass, "jm_transform_0", SimpleTransform.jvm_transform_0)



