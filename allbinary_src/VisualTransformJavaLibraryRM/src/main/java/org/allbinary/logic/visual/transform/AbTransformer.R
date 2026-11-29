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
# package org.allbinary.logic.visual.transform

AbTransformer.jclass <- JR.newClass("AbTransformer", function() JObject.jclass, function() list(BasicTransformerInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, transformInfoInterface = NULL, inputStream = NULL, uriResolver = NULL), FALSE)
AbTransformer.jclinitDone <- FALSE
AbTransformer.jclinit <- function() {
    if (!AbTransformer.jclinitDone) {
        AbTransformer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbTransformer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbTransformer.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    AbTransformer.jfields(this)
        this$transformInfoInterface <- transformInfoInterface
    invisible(this)
}
AbTransformer.jnew_1 <- function(jp1) { this <- JR.newObject(AbTransformer.jclass); AbTransformer.jinit_1(this, jp1); this }

AbTransformer.jvm_getTransformInfoInterface_0 <- function(this) {
        return(this$transformInfoInterface)
}
JR.defineMethod(AbTransformer.jclass, "jm_getTransformInfoInterface_0", AbTransformer.jvm_getTransformInfoInterface_0)

AbTransformer.jvm_setInputStream_1 <- function(this, inputStream) {
        this$inputStream <- inputStream
}
JR.defineMethod(AbTransformer.jclass, "jm_setInputStream_1", AbTransformer.jvm_setInputStream_1)

AbTransformer.jvm_setURIResolver_1 <- function(this, uriResolver) {
        this$uriResolver <- uriResolver
}
JR.defineMethod(AbTransformer.jclass, "jm_setURIResolver_1", AbTransformer.jvm_setURIResolver_1)

AbTransformer.jvm_getInputStream_0 <- function(this) {
        return(this$inputStream)
}
JR.defineMethod(AbTransformer.jclass, "jm_getInputStream_0", AbTransformer.jvm_getInputStream_0)

AbTransformer.jvm_getURIResolver_0 <- function(this) {
        return(this$uriResolver)
}
JR.defineMethod(AbTransformer.jclass, "jm_getURIResolver_0", AbTransformer.jvm_getURIResolver_0)

AbTransformer.jvm_getStreamSource_0 <- function(this) {
        return(StreamSource.jnew_1(JR.send(this, "jm_getInputStream_0")))
}
JR.defineMethod(AbTransformer.jclass, "jm_getStreamSource_0", AbTransformer.jvm_getStreamSource_0)

AbTransformer.jvm_translate_1 <- function(this, xmlDocumentStr) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XMLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("xml: \n", JR.str(xmlDocumentStr)), this, "translate(String xmlDocumentStr)")
            }
            if (is.null(JR.send(this, "jm_getURIResolver_0"))) {
                JR.throw(Exception.jnew_1("No URIResolver"))
            }
            result <- JR.send(XslHelper.jm_getInstance_0(), "jm_translate_3", JR.send(this, "jm_getURIResolver_0"), StreamSource.jnew_1(JR.send(this, "jm_getInputStream_0")), StreamSource.jnew_1(StringBufferInputStream.jnew_1(xmlDocumentStr)))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("translated xml: ", JR.str(result)), this, "translate(String xmlDocumentStr)")
            }
            transformInfoObjectConfigGeneratorInterface <- JR.send(TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this, "jm_getTransformInfoInterface_0"))
            return(JR.send(transformInfoObjectConfigGeneratorInterface, "jm_process_1", result))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.send(this$transformInfoInterface, "jm_log_0"), this, "translate(document)", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbTransformer.jclass, "jm_translate_1", AbTransformer.jvm_translate_1)



