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
# package views.business.context.modules.storefront.customizer.includes.style.theme

EditThemeValidationView.jclass <- JR.newClass("EditThemeValidationView", function() ThemeCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
EditThemeValidationView.jclinitDone <- FALSE
EditThemeValidationView.jclinit <- function() {
    if (!EditThemeValidationView.jclinitDone) {
        EditThemeValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditThemeValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

EditThemeValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ThemeCustomizerView.jinit_1(this, transformInfoInterface)
        EditThemeValidationView.jfields(this)
    invisible(this)
}
EditThemeValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(EditThemeValidationView.jclass); EditThemeValidationView.jinit_1(this, jp1); this }

EditThemeValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            categoryFactoryInterface <- StoreThemeCategoryFactory.jnew_1(JR.send(this, "jm_getTransformInfoInterface_0"))
            categoryLoaderInterface <- CategoryLoaderFactory.jm_getInstance_1(categoryFactoryInterface)
            rootStoreThemeCategoryInterface <- JR.send(categoryFactoryInterface, "jm_getRootInstance_0")
            storeThemeCategoryInterface <- JR.send(categoryLoaderInterface, "jm_getAll_1", rootStoreThemeCategoryInterface)
            this$validationInterface <- StoreThemeCategoryPathValidationView.jnew_1(storeThemeCategoryInterface)
            isValid <- JR.send(this$validationInterface, "jm_isValid_0")
            domNodeInterface <- this$validationInterface
            document <- DomDocumentHelper.jm_create_0()
            JR.send(document, "jm_appendChild_1", JR.send(domNodeInterface, "jm_toXmlNode_1", document))
            documentString <- XmlDocumentHelper.jm_toString_1(document)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Setting Data: ", JR.str(documentString)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            }
            JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_setData_1", documentString)
            return(isValid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(EditThemeValidationView.jclass, "jm_isValid_0", EditThemeValidationView.jvm_isValid_0)

EditThemeValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(this$validationInterface, "jm_validationInfo_0"))
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Getting Validation Info")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(EditThemeValidationView.jclass, "jm_validationInfo_0", EditThemeValidationView.jvm_validationInfo_0)

EditThemeValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditThemeValidationView.jclass, "jm_toValidationInfoDoc_0", EditThemeValidationView.jvm_toValidationInfoDoc_0)

EditThemeValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditThemeValidationView.jclass, "jm_toValidationInfoNode_1", EditThemeValidationView.jvm_toValidationInfoNode_1)

EditThemeValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditThemeValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditThemeValidationView.jclass, "jm_getTransformInfoInterface_0", EditThemeValidationView.jvm_getTransformInfoInterface_0)



