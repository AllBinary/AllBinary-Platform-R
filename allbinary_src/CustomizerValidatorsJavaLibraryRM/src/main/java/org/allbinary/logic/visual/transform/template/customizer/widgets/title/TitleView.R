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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

TitleView.jclass <- JR.newClass("TitleView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, title = NULL), FALSE)
TitleView.jcell_NAME <- NULL
TitleView.jclinitDone <- FALSE
TitleView.jclinit <- function() {
    if (!TitleView.jclinitDone) {
        TitleView.jclinitDone <<- TRUE
        TitleView.jcell_NAME <<- "None"
    }
    invisible(NULL)
}
TitleView.jstatic_NAME <- function() { TitleView.jclinit(); TitleView.jcell_NAME }
TitleView.jsetstatic_NAME <- function(jvalue) { TitleView.jclinit(); TitleView.jcell_NAME <<- jvalue; invisible(jvalue) }

TitleView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TitleView.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TitleView.jfields(this)
        this$title <- TitleView.jstatic_NAME()
    invisible(this)
}
TitleView.jnew_0 <- function() { this <- JR.newObject(TitleView.jclass); TitleView.jinit_0(this); this }

TitleView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
TitleView.jnew_1 <- function(jp1) { this <- JR.newObject(TitleView.jclass); TitleView.jinit_1(this, jp1); this }

TitleView.jvm_getTitle_0 <- function(this) {
        return(this$title)
}
JR.defineMethod(TitleView.jclass, "jm_getTitle_0", TitleView.jvm_getTitle_0)

TitleView.jvm_getFormData_1 <- function(this, hashMap) {
        this$title <- JR.send(hashMap, "jm_get_1", JR.get(TitleData.jm_getInstance_0(), "TEXT"))
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$title)) {
            this$title <- TitleView.jstatic_NAME()
        }
}
JR.defineMethod(TitleView.jclass, "jm_getFormData_1", TitleView.jvm_getFormData_1)

TitleView.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(TitleData.jm_getInstance_0(), "TEXT"), JR.send(this, "jm_getTitle_0"))
        return(hashMap)
}
JR.defineMethod(TitleView.jclass, "jm_toHashMap_0", TitleView.jvm_toHashMap_0)

TitleView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMap_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("TitleView HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode()")
        }
        return(ModDomHelper.jm_createNameValueNodes_3(document, JR.get(TitleData.jm_getInstance_0(), "NAME"), hashMap))
}
JR.defineMethod(TitleView.jclass, "jm_toXmlNode_1", TitleView.jvm_toXmlNode_1)



