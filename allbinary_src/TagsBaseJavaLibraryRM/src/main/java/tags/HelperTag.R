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
# package tags

HelperTag.jclass <- JR.newClass("HelperTag", function() PropertiesTag.jclass, function() list(),
    list(logUtil = NULL, tagHelperFactoryInterface = NULL, anyType = NULL), FALSE)
HelperTag.jclinitDone <- FALSE
HelperTag.jclinit <- function() {
    if (!HelperTag.jclinitDone) {
        HelperTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HelperTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HelperTag.jinit_1 <- function(this, tagHelperFactoryInterface) {
    PropertiesTag.jinit_0(this)
    HelperTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        this$tagHelperFactoryInterface <- tagHelperFactoryInterface
    invisible(this)
}
HelperTag.jnew_1 <- function(jp1) { this <- JR.newObject(HelperTag.jclass); HelperTag.jinit_1(this, jp1); this }

HelperTag.jvm_setHelper_0 <- function(this) {
        if (is.null(this$anyType)) {
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Creating TagHelper with: \n", JR.str(JR.toString(JR.send(this, "jm_getPropertiesHashMap_0")))), this, "doStartTag")
            }
            this$anyType <- JR.send(this$tagHelperFactoryInterface, "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
        }
}
JR.defineMethod(HelperTag.jclass, "jm_setHelper_0", HelperTag.jvm_setHelper_0)

HelperTag.jvm_getHelper_0 <- function(this) {
        return(this$anyType)
}
JR.defineMethod(HelperTag.jclass, "jm_getHelper_0", HelperTag.jvm_getHelper_0)

HelperTag.jvm_doEndTag_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", "Tag Ended", this, "doEndTag")
        }
        this$anyType <- NULL
        return(JR.sendSuper(HelperTag.jclass, this, "jm_doEndTag_0"))
}
JR.defineMethod(HelperTag.jclass, "jm_doEndTag_0", HelperTag.jvm_doEndTag_0)



