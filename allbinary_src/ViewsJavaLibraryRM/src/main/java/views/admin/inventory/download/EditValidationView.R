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
# package views.admin.inventory.download

EditValidationView.jclass <- JR.newClass("EditValidationView", function() DownloadableInventoryItemView.jclass, function() list(ValidationComponentInterface.jclass),
    list(downloadItemId = NULL), FALSE)
EditValidationView.jclinitDone <- FALSE
EditValidationView.jclinit <- function() {
    if (!EditValidationView.jclinitDone) {
        EditValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditValidationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

EditValidationView.jinit_1 <- function(this, transformInfoInterface) {
        DownloadableInventoryItemView.jinit_2(this, transformInfoInterface, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        EditValidationView.jfields(this)
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
EditValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(EditValidationView.jclass); EditValidationView.jinit_1(this, jp1); this }

EditValidationView.jvm_getFormData_0 <- function(this) {
        hashMap <- JR.send(RequestParams.jnew_1(this$request), "jm_toHashMap_0")
        if (is.null(hashMap)) {
            JR.throw(Exception.jnew_1("No Request Params Found"))
        }
        this$id <- JR.send(hashMap, "jm_get_1", JR.get(this$basicItemData, "ID"))
        this$downloadItemId <- JR.send(hashMap, "jm_get_1", DownloadItemData.jstatic_ID())
}
JR.defineMethod(EditValidationView.jclass, "jm_getFormData_0", EditValidationView.jvm_getFormData_0)

EditValidationView.jvm_isValid_0 <- function(this) {
        if (is.null(this$id) || !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", this$id)) {
            return(FALSE)
        }
        this$itemInterface <- JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_getItem_1", this$id)
        if (is.null(this$itemInterface)) {
            return(FALSE)
        }
        downloadable <- Integer.jm_parseInt_1(JR.send(this$itemInterface, "jm_getDownloads_0"))
        if (downloadable != 0) {
            downloadItemsEntity <- JR.send(DownloadItemsEntityFactory.jm_getInstance_0(), "jm_getDownloadItemsEntityInstance_0")
            vector <- JR.send(downloadItemsEntity, "jm_getForItem_2", this$id, this$downloadItemId)
            if (JR.send(vector, "jm_size_0") != 1) {
                return(FALSE)
            }
            this$downloadableItem <- JR.send(vector, "jm_get_1", 0)
        } else {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(EditValidationView.jclass, "jm_isValid_0", EditValidationView.jvm_isValid_0)

EditValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditValidationView.jclass, "jm_toValidationInfoDoc_0", EditValidationView.jvm_toValidationInfoDoc_0)

EditValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditValidationView.jclass, "jm_toValidationInfoNode_1", EditValidationView.jvm_toValidationInfoNode_1)

EditValidationView.jvm_validationInfo_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        if (is.null(this$id) || !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", this$id)) {
            JR.send(stringBuffer, "jm_append_1", "Id is not valid.<br />")
        }
        if (is.null(JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_getItem_1", this$id))) {
            JR.send(stringBuffer, "jm_append_1", "Item does not exist.<br />")
        }
        downloadable <- Integer.jm_parseInt_1(JR.send(this$itemInterface, "jm_getDownloads_0"))
        if (downloadable != 0) {
            if (is.null(this$downloadableItem)) {
                JR.send(stringBuffer, "jm_append_1", "DownloadableItem does not exist for item.<br />")
            }
        } else {
            JR.send(stringBuffer, "jm_append_1", "Item should not have DownloadableItem.<br />")
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(EditValidationView.jclass, "jm_validationInfo_0", EditValidationView.jvm_validationInfo_0)

EditValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditValidationView.jclass, "jm_getTransformInfoInterface_0", EditValidationView.jvm_getTransformInfoInterface_0)



