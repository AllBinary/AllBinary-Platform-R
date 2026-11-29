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
# package taghelpers

InventoryHelperFactory.jclass <- JR.newClass("InventoryHelperFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
InventoryHelperFactory.jclinitDone <- FALSE
InventoryHelperFactory.jclinit <- function() {
    if (!InventoryHelperFactory.jclinitDone) {
        InventoryHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InventoryHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventoryHelperFactory.jfields(this)
    invisible(this)
}
InventoryHelperFactory.jnew_0 <- function() { this <- JR.newObject(InventoryHelperFactory.jclass); InventoryHelperFactory.jinit_0(this); this }

InventoryHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            return(InventoryHelper.jnew_2(hashMap, pageContext))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryHelperFactory.jclass, "jm_getInstance_2", InventoryHelperFactory.jvm_getInstance_2)



