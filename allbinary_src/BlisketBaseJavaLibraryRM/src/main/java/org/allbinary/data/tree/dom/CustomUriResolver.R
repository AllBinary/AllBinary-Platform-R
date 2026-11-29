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

CustomUriResolver.jclass <- JR.newClass("CustomUriResolver", function() JObject.jclass, function() list(URIResolver.jclass),
    list(logUtil = NULL, uriResolverStrings = NULL, path = NULL, basicURIResolver = NULL), FALSE)
CustomUriResolver.jclinitDone <- FALSE
CustomUriResolver.jclinit <- function() {
    if (!CustomUriResolver.jclinitDone) {
        CustomUriResolver.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomUriResolver.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$uriResolverStrings <- URIResolverStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CustomUriResolver.jinit_2 <- function(this, path, basicURIResolver) {
    JObject.jinit_0(this)
    CustomUriResolver.jfields(this)
        this$path <- path
        this$basicURIResolver <- basicURIResolver
    invisible(this)
}
CustomUriResolver.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CustomUriResolver.jclass); CustomUriResolver.jinit_2(this, jp1, jp2); this }

CustomUriResolver.jvm_resolve_2 <- function(this, href, base) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$path)
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
            JR.send(stringBuffer, "jm_append_1", href)
            fileAbPath <- AbFilePath.jnew_1(JR.toString(stringBuffer))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XMLLOGGING"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "ATTEMPT"))
                JR.send(stringBuffer, "jm_append_1", href)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "BASE"))
                JR.send(stringBuffer, "jm_append_1", base)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "NEW_PATH"))
                JR.send(stringBuffer, "jm_append_1", JR.toString(fileAbPath))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "NOTE"))
                JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "URL_GLOBAL"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "REQUIRED_EXTENSION"))
                JR.send(stringBuffer, "jm_append_1", JR.send(this$basicURIResolver, "jm_getExtension_0"))
            }
            return(StreamSource.jnew_1(JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoTemplateData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoTemplateData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_getInputStream_1", fileAbPath)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, TransformerException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(TransformerException.jnew_1(e))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomUriResolver.jclass, "jm_resolve_2", CustomUriResolver.jvm_resolve_2)

CustomUriResolver.jvm_toString_0 <- function(this) {
        return(this$path)
}
JR.defineMethod(CustomUriResolver.jclass, "jm_toString_0", CustomUriResolver.jvm_toString_0)



