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
# package views.business.context.modules.storefront.customizer.bodies.generic.title

TitleBodyCustomizerView.jclass <- JR.newClass("TitleBodyCustomizerView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, titleBody = NULL), FALSE)
TitleBodyCustomizerView.jcell_NAME <- NULL
TitleBodyCustomizerView.jclinitDone <- FALSE
TitleBodyCustomizerView.jclinit <- function() {
    if (!TitleBodyCustomizerView.jclinitDone) {
        TitleBodyCustomizerView.jclinitDone <<- TRUE
        TitleBodyCustomizerView.jcell_NAME <<- "None"
    }
    invisible(NULL)
}
TitleBodyCustomizerView.jstatic_NAME <- function() { TitleBodyCustomizerView.jclinit(); TitleBodyCustomizerView.jcell_NAME }
TitleBodyCustomizerView.jsetstatic_NAME <- function(jvalue) { TitleBodyCustomizerView.jclinit(); TitleBodyCustomizerView.jcell_NAME <<- jvalue; invisible(jvalue) }

TitleBodyCustomizerView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TitleBodyCustomizerView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        TitleBodyCustomizerView.jfields(this)
    invisible(this)
}
TitleBodyCustomizerView.jnew_1 <- function(jp1) { this <- JR.newObject(TitleBodyCustomizerView.jclass); TitleBodyCustomizerView.jinit_1(this, jp1); this }

TitleBodyCustomizerView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this$titleBody)
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(TitleBodyCustomizerView.jclass, "jm_addDomNodeInterfaces_0", TitleBodyCustomizerView.jvm_addDomNodeInterfaces_0)

TitleBodyCustomizerView.jvm_toXmlNode_1 <- function(this, document) {
        pageName <- JR.send(TransformTemplateCustomizerUtil.jm_getInstance_0(), "jm_getPageNameHack_2", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"), JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", pageName)) {
            pageName <- TitleBodyCustomizerView.jstatic_NAME()
        }
        return(ModDomHelper.jm_createNameValueNodes_3(document, JR.get(PageData.jm_getInstance_0(), "NAME"), pageName))
}
JR.defineMethod(TitleBodyCustomizerView.jclass, "jm_toXmlNode_1", TitleBodyCustomizerView.jvm_toXmlNode_1)

TitleBodyCustomizerView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- XmlDocumentHelper.jm_toString_1(JR.send(this, "jm_getDoc_0"))
            result <- JR.send(StoreTransformer.jnew_2(this$abeClientInformation, JR.send(this, "jm_getTransformInfoInterface_0")), "jm_translate_1", success)
            return(StringEscapeUtils.jm_unescapeHtml3_1(result))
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
JR.defineMethod(TitleBodyCustomizerView.jclass, "jm_view_0", TitleBodyCustomizerView.jvm_view_0)



