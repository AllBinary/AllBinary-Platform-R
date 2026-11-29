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

StoreUriResolver.jclass <- JR.newClass("StoreUriResolver", function() JObject.jclass, function() list(URIResolver.jclass),
    list(logUtil = NULL, uriResolverStrings = NULL, basicURIResolver = NULL, parentTransformInfoInterface = NULL), FALSE)
StoreUriResolver.jclinitDone <- FALSE
StoreUriResolver.jclinit <- function() {
    if (!StoreUriResolver.jclinitDone) {
        StoreUriResolver.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreUriResolver.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$uriResolverStrings <- URIResolverStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreUriResolver.jinit_2 <- function(this, parentTransformInfoInterface, basicURIResolver) {
    JObject.jinit_0(this)
    StoreUriResolver.jfields(this)
        this$parentTransformInfoInterface <- parentTransformInfoInterface
        this$basicURIResolver <- basicURIResolver
    invisible(this)
}
StoreUriResolver.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StoreUriResolver.jclass); StoreUriResolver.jinit_2(this, jp1, jp2); this }

StoreUriResolver.jvm_resolve_2 <- function(this, href, base) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            transformInfoHttpStoreInterface <- this$parentTransformInfoInterface
            JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0()), "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH")), "jm_append_1", JR.send(transformInfoHttpStoreInterface, "jm_getStoreName_0")), "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")), "jm_append_1", href)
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
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$uriResolverStrings, "RESOLVE"))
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
JR.defineMethod(StoreUriResolver.jclass, "jm_resolve_2", StoreUriResolver.jvm_resolve_2)

StoreUriResolver.jvm_toString_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH")))), "{Store Name if Any}/{import url}"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return("StoreUriResolver - Does not work without webapp path should be changed")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreUriResolver.jclass, "jm_toString_0", StoreUriResolver.jvm_toString_0)



