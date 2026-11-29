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

ThemeCustomizerView.jclass <- JR.newClass("ThemeCustomizerView", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL, validationInterface = NULL), FALSE)
ThemeCustomizerView.jclinitDone <- FALSE
ThemeCustomizerView.jclinit <- function() {
    if (!ThemeCustomizerView.jclinitDone) {
        ThemeCustomizerView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThemeCustomizerView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ThemeCustomizerView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        ThemeCustomizerView.jfields(this)
    invisible(this)
}
ThemeCustomizerView.jnew_1 <- function(jp1) { this <- JR.newObject(ThemeCustomizerView.jclass); ThemeCustomizerView.jinit_1(this, jp1); this }

ThemeCustomizerView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this$validationInterface)
}
JR.defineMethod(ThemeCustomizerView.jclass, "jm_addDomNodeInterfaces_0", ThemeCustomizerView.jvm_addDomNodeInterfaces_0)

ThemeCustomizerView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(ThemeCustomizerView.jclass, this, "jm_view_0"))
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
JR.defineMethod(ThemeCustomizerView.jclass, "jm_view_0", ThemeCustomizerView.jvm_view_0)



