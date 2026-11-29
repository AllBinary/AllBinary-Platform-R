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
# package admin.taghelpers

CustomItemsHelperFactory.jclass <- JR.newClass("CustomItemsHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
CustomItemsHelperFactory.jclinitDone <- FALSE
CustomItemsHelperFactory.jclinit <- function() {
    if (!CustomItemsHelperFactory.jclinitDone) {
        CustomItemsHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomItemsHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

CustomItemsHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    CustomItemsHelperFactory.jfields(this)
    invisible(this)
}
CustomItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(CustomItemsHelperFactory.jclass); CustomItemsHelperFactory.jinit_0(this); this }

CustomItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(CustomItemsHelper.jnew_2(hashMap, pageContext))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CustomItemsHelperFactory.jclass, "jm_getInstance_2", CustomItemsHelperFactory.jvm_getInstance_2)



