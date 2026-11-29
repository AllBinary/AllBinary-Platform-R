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
# package tags.admin.customizers

ViewCustomizersTag.jclass <- JR.newClass("ViewCustomizersTag", function() StoreValidationTransformTag.jclass, function() list(),
    list(), FALSE)
ViewCustomizersTag.jclinitDone <- FALSE
ViewCustomizersTag.jclinit <- function() {
    if (!ViewCustomizersTag.jclinitDone) {
        ViewCustomizersTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewCustomizersTag.jfields <- function(this) {
    invisible(NULL)
}

ViewCustomizersTag.jinit_0 <- function(this) {
    StoreValidationTransformTag.jinit_0(this)
    ViewCustomizersTag.jfields(this)
    invisible(this)
}
ViewCustomizersTag.jnew_0 <- function() { this <- JR.newObject(ViewCustomizersTag.jclass); ViewCustomizersTag.jinit_0(this); this }

ViewCustomizersTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setName_1", "Add Validation Customizers View")
            JR.send(this, "jm_setObjectFile_1", "views.admin.customizers.CustomizersValidationView")
            return(JR.sendSuper(ViewCustomizersTag.jclass, this, "jm_doStartTag_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(StoreValidationTransformTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ViewCustomizersTag.jclass, "jm_doStartTag_0", ViewCustomizersTag.jvm_doStartTag_0)



