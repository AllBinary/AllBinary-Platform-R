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

BasicUriResolver.jclass <- JR.newClass("BasicUriResolver", function() JObject.jclass, function() list(URIResolver.jclass),
    list(logUtil = NULL, uriResolverStrings = NULL, extension = NULL), FALSE)
BasicUriResolver.jclinitDone <- FALSE
BasicUriResolver.jclinit <- function() {
    if (!BasicUriResolver.jclinitDone) {
        BasicUriResolver.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicUriResolver.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$uriResolverStrings <- URIResolverStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BasicUriResolver.jinit_1 <- function(this, extension) {
    JObject.jinit_0(this)
    BasicUriResolver.jfields(this)
        this$extension <- extension
    invisible(this)
}
BasicUriResolver.jnew_1 <- function(jp1) { this <- JR.newObject(BasicUriResolver.jclass); BasicUriResolver.jinit_1(this, jp1); this }

BasicUriResolver.jvm_getExtension_0 <- function(this) {
        return(this$extension)
}
JR.defineMethod(BasicUriResolver.jclass, "jm_getExtension_0", BasicUriResolver.jvm_getExtension_0)

BasicUriResolver.jvm_resolve_2 <- function(this, href, base) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
            JR.send(stringBuffer, "jm_append_1", href)
            abPath <- AbFilePath.jnew_1(JR.toString(stringBuffer))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XMLLOGGING"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "ATTEMPT"))
                JR.send(stringBuffer, "jm_append_1", href)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "BASE"))
                JR.send(stringBuffer, "jm_append_1", base)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "NEW_PATH"))
                JR.send(stringBuffer, "jm_append_1", JR.toString(abPath))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "NOTE"))
                JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "URL_GLOBAL"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "REQUIRED_EXTENSION"))
                JR.send(stringBuffer, "jm_append_1", this$extension)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$uriResolverStrings, "RESOLVE"))
            }
            return(StreamSource.jnew_1(JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoTemplateData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoTemplateData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_getInputStream_1", abPath)))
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
JR.defineMethod(BasicUriResolver.jclass, "jm_resolve_2", BasicUriResolver.jvm_resolve_2)

BasicUriResolver.jvm_toString_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
            JR.send(stringBuffer, "jm_append_1", JR.get(this$uriResolverStrings, "IMPORT_URL"))
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return("BasicUriResolver - Does not work without webapp path should be changed")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicUriResolver.jclass, "jm_toString_0", BasicUriResolver.jvm_toString_0)



