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
# package org.allbinary.logic.visual.transform.template.util

TransformTemplateCustomizerUtil.jclass <- JR.newClass("TransformTemplateCustomizerUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, CUSTOMIZER_NAME = NULL, BODY_VIEWNAMEKEY = NULL, TITLE_VIEWNAMEKEY = NULL, GLOBALS_NEW = NULL, GLOBALS_INSERT = NULL, GLOBALS_DELETE = NULL, GLOBALS_EDIT = NULL, GLOBALS_UPDATE = NULL), FALSE)
TransformTemplateCustomizerUtil.jcell_instance <- NULL
TransformTemplateCustomizerUtil.jclinitDone <- FALSE
TransformTemplateCustomizerUtil.jclinit <- function() {
    if (!TransformTemplateCustomizerUtil.jclinitDone) {
        TransformTemplateCustomizerUtil.jclinitDone <<- TRUE
        TransformTemplateCustomizerUtil.jcell_instance <<- TransformTemplateCustomizerUtil.jnew_0()
    }
    invisible(NULL)
}
TransformTemplateCustomizerUtil.jstatic_instance <- function() { TransformTemplateCustomizerUtil.jclinit(); TransformTemplateCustomizerUtil.jcell_instance }
TransformTemplateCustomizerUtil.jsetstatic_instance <- function(jvalue) { TransformTemplateCustomizerUtil.jclinit(); TransformTemplateCustomizerUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TransformTemplateCustomizerUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransformTemplateCustomizerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformTemplateCustomizerUtil.jfields(this)
        commonStrings <- CommonStrings.jm_getInstance_0()
        SPACE <- JR.get(CommonSeps.jm_getInstance_0(), "SPACE")
        this$CUSTOMIZER_NAME <- JR.concat(JR.str(SPACE), JR.str(CustomizerTransformInfoData.jstatic_NAME()))
        this$BODY_VIEWNAMEKEY <- JR.concat(JR.str(SPACE), JR.str(JR.get(BodyData.jm_getInstance_0(), "VIEWNAMEKEY")))
        this$TITLE_VIEWNAMEKEY <- JR.concat(JR.str(SPACE), JR.str(JR.get(TitleData.jm_getInstance_0(), "VIEWNAMEKEY")))
        this$GLOBALS_NEW <- JR.concat(JR.str(GLOBALS2.jstatic_NEW()), JR.str(SPACE))
        this$GLOBALS_INSERT <- JR.concat(JR.str(JR.get(commonStrings, "INSERT")), JR.str(SPACE))
        this$GLOBALS_DELETE <- JR.concat(JR.str(JR.get(commonStrings, "DELETE")), JR.str(SPACE))
        this$GLOBALS_EDIT <- JR.concat(JR.str(GLOBALS2.jstatic_EDIT()), JR.str(SPACE))
        this$GLOBALS_UPDATE <- JR.concat(JR.str(JR.get(commonStrings, "UPDATE")), JR.str(SPACE))
    invisible(this)
}
TransformTemplateCustomizerUtil.jnew_0 <- function() { this <- JR.newObject(TransformTemplateCustomizerUtil.jclass); TransformTemplateCustomizerUtil.jinit_0(this); this }

TransformTemplateCustomizerUtil.jm_getInstance_0 <- function() {
        return(TransformTemplateCustomizerUtil.jstatic_instance())
}

TransformTemplateCustomizerUtil.jvm_getPageNameHack_2 <- function(this, viewName, storeName) {
        SPACE <- JR.get(CommonSeps.jm_getInstance_0(), "SPACE")
        ONE_EMPTY_STRING_ARRAY <- JR.get(StringUtil.jm_getInstance_0(), "ONE_EMPTY_STRING_ARRAY")
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), JR.concat(JR.str(viewName), JR.str(SPACE))), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), JR.concat(JR.str(storeName), JR.str(SPACE))), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$CUSTOMIZER_NAME), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$BODY_VIEWNAMEKEY), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$TITLE_VIEWNAMEKEY), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$GLOBALS_NEW), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$GLOBALS_INSERT), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$GLOBALS_DELETE), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$GLOBALS_EDIT), ONE_EMPTY_STRING_ARRAY)
        JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), this$GLOBALS_UPDATE), ONE_EMPTY_STRING_ARRAY)
        replace <- NULL
        rootViewName <- JR.send(replace, "jm_all_1", viewName)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("RootViewName for ObjectConfig: ", JR.str(rootViewName)), this, "getPageNameHack")
        }
        return(rootViewName)
}
JR.defineMethod(TransformTemplateCustomizerUtil.jclass, "jm_getPageNameHack_2", TransformTemplateCustomizerUtil.jvm_getPageNameHack_2)



