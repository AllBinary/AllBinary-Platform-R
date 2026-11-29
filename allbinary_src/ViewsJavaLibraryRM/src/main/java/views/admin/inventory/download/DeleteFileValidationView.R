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

DeleteFileValidationView.jclass <- JR.newClass("DeleteFileValidationView", function() DownloadableInventoryItemView.jclass, function() list(ValidationComponentInterface.jclass),
    list(downloadItemId = NULL), FALSE)
DeleteFileValidationView.jclinitDone <- FALSE
DeleteFileValidationView.jclinit <- function() {
    if (!DeleteFileValidationView.jclinitDone) {
        DeleteFileValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DeleteFileValidationView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

DeleteFileValidationView.jinit_1 <- function(this, transformInfoInterface) {
        DownloadableInventoryItemView.jinit_2(this, transformInfoInterface, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        DeleteFileValidationView.jfields(this)
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
DeleteFileValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(DeleteFileValidationView.jclass); DeleteFileValidationView.jinit_1(this, jp1); this }

DeleteFileValidationView.jvm_getFormData_0 <- function(this) {
        hashMap <- JR.send(RequestParams.jnew_1(this$request), "jm_toHashMap_0")
        if (is.null(hashMap)) {
            JR.throw(Exception.jnew_1("No Request Params Found"))
        }
        this$id <- JR.send(hashMap, "jm_get_1", JR.get(this$basicItemData, "ID"))
        this$downloadItemId <- JR.send(hashMap, "jm_get_1", DownloadItemData.jstatic_ID())
}
JR.defineMethod(DeleteFileValidationView.jclass, "jm_getFormData_0", DeleteFileValidationView.jvm_getFormData_0)

DeleteFileValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (is.null(this$id) || !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", this$id)) {
                return(FALSE)
            }
            inventoryEntity <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
            this$itemInterface <- JR.send(inventoryEntity, "jm_getItem_1", this$id)
            if (is.null(this$itemInterface)) {
                return(FALSE)
            }
            downloadItemsEntity <- JR.send(DownloadItemsEntityFactory.jm_getInstance_0(), "jm_getDownloadItemsEntityInstance_0")
            vector <- JR.send(downloadItemsEntity, "jm_getForItem_2", this$id, this$downloadItemId)
            if (JR.send(vector, "jm_size_0") != 1) {
                return(FALSE)
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DeleteFileValidationView.jclass, "jm_isValid_0", DeleteFileValidationView.jvm_isValid_0)

DeleteFileValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DeleteFileValidationView.jclass, "jm_toValidationInfoDoc_0", DeleteFileValidationView.jvm_toValidationInfoDoc_0)

DeleteFileValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(DeleteFileValidationView.jclass, "jm_toValidationInfoNode_1", DeleteFileValidationView.jvm_toValidationInfoNode_1)

DeleteFileValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (is.null(this$id) || !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", this$id)) {
                JR.send(stringBuffer, "jm_append_1", "Id is not valid.<br />")
            }
            if (is.null(JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_getItem_1", this$id))) {
                JR.send(stringBuffer, "jm_append_1", "Item does not exist.<br />")
            }
            downloadItemsEntity <- JR.send(DownloadItemsEntityFactory.jm_getInstance_0(), "jm_getDownloadItemsEntityInstance_0")
            vector <- JR.send(downloadItemsEntity, "jm_getForItem_2", this$id, this$downloadItemId)
            if (JR.send(vector, "jm_size_0") == 0) {
                JR.send(stringBuffer, "jm_append_1", "DownloadItem does not exist.<br />")
            }
            if (JR.send(vector, "jm_size_0") > 1) {
                JR.send(stringBuffer, "jm_append_1", "To Many DownloadItems exist.<br />")
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return("Unkown Validation Error.<br />")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DeleteFileValidationView.jclass, "jm_validationInfo_0", DeleteFileValidationView.jvm_validationInfo_0)

DeleteFileValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(DeleteFileValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(DeleteFileValidationView.jclass, "jm_getTransformInfoInterface_0", DeleteFileValidationView.jvm_getTransformInfoInterface_0)



