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
# package org.allbinary.input.automation.module.generic.configuration.profile

GenericProfileDataWorkerType.jclass <- JR.newClass("GenericProfileDataWorkerType", function() JObject.jclass, function() list(GenericProfileDataWorkerTypeInterface.jclass),
    list(name = NULL), FALSE)
GenericProfileDataWorkerType.jcell_hashMap <- NULL
GenericProfileDataWorkerType.jcell_SAVED_CAPTURE <- NULL
GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE <- NULL
GenericProfileDataWorkerType.jcell_COMPARISON <- NULL
GenericProfileDataWorkerType.jcell_MOTION <- NULL
GenericProfileDataWorkerType.jclinitDone <- FALSE
GenericProfileDataWorkerType.jclinit <- function() {
    if (!GenericProfileDataWorkerType.jclinitDone) {
        GenericProfileDataWorkerType.jclinitDone <<- TRUE
        GenericProfileDataWorkerType.jcell_hashMap <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        GenericProfileDataWorkerType.jcell_SAVED_CAPTURE <<- SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE()
        GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE <<- GenericProfileDataWorkerType.jnew_1(JR.concat("Screen ", JR.str(JR.send(InputImageType.jstatic_CAPTURE(), "jm_getName_0"))))
        GenericProfileDataWorkerType.jcell_COMPARISON <<- GenericProfileDataWorkerType.jnew_1(JR.send(InputImageType.jstatic_COMPARISON(), "jm_getName_0"))
        GenericProfileDataWorkerType.jcell_MOTION <<- GenericProfileDataWorkerType.jnew_1(JR.send(InputImageType.jstatic_MOTION(), "jm_getName_0"))
    }
    invisible(NULL)
}
GenericProfileDataWorkerType.jstatic_hashMap <- function() { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_hashMap }
GenericProfileDataWorkerType.jsetstatic_hashMap <- function(jvalue) { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_hashMap <<- jvalue; invisible(jvalue) }
GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE <- function() { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_SAVED_CAPTURE }
GenericProfileDataWorkerType.jsetstatic_SAVED_CAPTURE <- function(jvalue) { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_SAVED_CAPTURE <<- jvalue; invisible(jvalue) }
GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE <- function() { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE }
GenericProfileDataWorkerType.jsetstatic_SCREEN_CAPTURE <- function(jvalue) { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE <<- jvalue; invisible(jvalue) }
GenericProfileDataWorkerType.jstatic_COMPARISON <- function() { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_COMPARISON }
GenericProfileDataWorkerType.jsetstatic_COMPARISON <- function(jvalue) { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_COMPARISON <<- jvalue; invisible(jvalue) }
GenericProfileDataWorkerType.jstatic_MOTION <- function() { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_MOTION }
GenericProfileDataWorkerType.jsetstatic_MOTION <- function(jvalue) { GenericProfileDataWorkerType.jclinit(); GenericProfileDataWorkerType.jcell_MOTION <<- jvalue; invisible(jvalue) }

GenericProfileDataWorkerType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GenericProfileDataWorkerType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    GenericProfileDataWorkerType.jfields(this)
        JR.send(this, "jm_setName_1", name)
        JR.send(GenericProfileDataWorkerType.jstatic_hashMap(), "jm_put_2", JR.send(this, "jm_getName_0"), this)
    invisible(this)
}
GenericProfileDataWorkerType.jnew_1 <- function(jp1) { this <- JR.newObject(GenericProfileDataWorkerType.jclass); GenericProfileDataWorkerType.jinit_1(this, jp1); this }

GenericProfileDataWorkerType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GenericProfileDataWorkerType.jclass, "jm_getName_0", GenericProfileDataWorkerType.jvm_getName_0)

GenericProfileDataWorkerType.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GenericProfileDataWorkerType.jclass, "jm_setName_1", GenericProfileDataWorkerType.jvm_setName_1)

GenericProfileDataWorkerType.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createTextNode_3(document, GenericProfileDataWorkerData.jstatic_NAME(), this$name)
        return(node)
}
JR.defineMethod(GenericProfileDataWorkerType.jclass, "jm_toXmlNode_1", GenericProfileDataWorkerType.jvm_toXmlNode_1)

GenericProfileDataWorkerType.jvm_toString_0 <- function(this) {
        return(JR.concat("GenericProfileDataWorkerType: ", JR.str(JR.send(this, "jm_getName_0"))))
}
JR.defineMethod(GenericProfileDataWorkerType.jclass, "jm_toString_0", GenericProfileDataWorkerType.jvm_toString_0)

GenericProfileDataWorkerType.jm_getInstance_1 <- function(node) {
        name <- DomNodeHelper.jm_getTextNodeValue_1(node)
        return(JR.send(GenericProfileDataWorkerType.jstatic_hashMap(), "jm_get_1", name))
}



