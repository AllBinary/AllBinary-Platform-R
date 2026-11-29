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

NewValidationView.jclass <- JR.newClass("NewValidationView", function() DownloadableInventoryItemView.jclass, function() list(ValidationComponentInterface.jclass),
    list(), FALSE)
NewValidationView.jclinitDone <- FALSE
NewValidationView.jclinit <- function() {
    if (!NewValidationView.jclinitDone) {
        NewValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewValidationView.jfields <- function(this) {
    invisible(NULL)
}

NewValidationView.jinit_1 <- function(this, transformInfoInterface) {
        DownloadableInventoryItemView.jinit_2(this, transformInfoInterface, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        NewValidationView.jfields(this)
        this$itemInterface <- BasicItem.jnew_0()
        this$downloadableItem <- DownloadableItem.jnew_1(JR.send(this$itemInterface, "jm_getId_0"))
    invisible(this)
}
NewValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(NewValidationView.jclass); NewValidationView.jinit_1(this, jp1); this }

NewValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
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
JR.defineMethod(NewValidationView.jclass, "jm_isValid_0", NewValidationView.jvm_isValid_0)

NewValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewValidationView.jclass, "jm_toValidationInfoDoc_0", NewValidationView.jvm_toValidationInfoDoc_0)

NewValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(NewValidationView.jclass, "jm_toValidationInfoNode_1", NewValidationView.jvm_toValidationInfoNode_1)

NewValidationView.jvm_validationInfo_0 <- function(this) {
        return("Error Creating New Downloadable Item")
}
JR.defineMethod(NewValidationView.jclass, "jm_validationInfo_0", NewValidationView.jvm_validationInfo_0)

NewValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(NewValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(NewValidationView.jclass, "jm_getTransformInfoInterface_0", NewValidationView.jvm_getTransformInfoInterface_0)



