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
# package views.admin.customizers

CustomizersView.jclass <- JR.newClass("CustomizersView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, customizersVector = NULL), FALSE)
CustomizersView.jclinitDone <- FALSE
CustomizersView.jclinit <- function() {
    if (!CustomizersView.jclinitDone) {
        CustomizersView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomizersView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CustomizersView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        CustomizersView.jfields(this)
        this$customizersVector <- JR.send(TransformInfoEntityBuilder.jm_getInstance_0(), "jm_getNames_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
    invisible(this)
}
CustomizersView.jnew_1 <- function(jp1) { this <- JR.newObject(CustomizersView.jclass); CustomizersView.jinit_1(this, jp1); this }

CustomizersView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            node <- JR.send(document, "jm_createElement_1", TransformTemplateCustomizersData.jstatic_NAME())
            unsortedCustomizerViewVector <- BasicArrayListD.jnew_0()
            size <- JR.send(this$customizersVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                viewName <- JR.send(this$customizersVector, "jm_get_1", index)
                if (JR.indexOf(viewName, CustomizerTransformInfoData.jstatic_NAME()) > 0 && JR.indexOf(viewName, GLOBALS2.jstatic_EDIT()) > 0 && JR.indexOf(viewName, JR.get(BodyData.jm_getInstance_0(), "VIEWNAMEKEY")) > 0 && JR.indexOf(viewName, JR.get(TitleData.jm_getInstance_0(), "VIEWNAMEKEY")) > 0) {
                    JR.send(unsortedCustomizerViewVector, "jm_add_1", viewName)
                }
                    index <- JR.i32(index + 1)
                }
            }
            objectArray <- JR.send(unsortedCustomizerViewVector, "jm_toArray_0")
            Arrays.jm_sort_2(objectArray, StringComparator.jnew_0())
            {
                index <- 0
                while (index < JR.alength(objectArray)) {
                viewName <- JR.aget(objectArray, index)
                viewNameNode <- ModDomHelper.jm_createNameValueNodes_4(document, TransformTemplateCustomizerData.jstatic_NAME(), viewName, JR.send(TransformTemplateCustomizerUtil.jm_getInstance_0(), "jm_getPageNameHack_2", viewName, JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0")))
                JR.send(node, "jm_appendChild_1", viewNameNode)
                    index <- JR.i32(index + 1)
                }
            }
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomizersView.jclass, "jm_toXmlNode_1", CustomizersView.jvm_toXmlNode_1)

CustomizersView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(CustomizersView.jclass, "jm_addDomNodeInterfaces_0", CustomizersView.jvm_addDomNodeInterfaces_0)

CustomizersView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(CustomizersView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomizersView.jclass, "jm_view_0", CustomizersView.jvm_view_0)



