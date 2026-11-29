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

CustomLoaderHelperFactory.jclass <- JR.newClass("CustomLoaderHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
CustomLoaderHelperFactory.jcell_CLASSNAME <- NULL
CustomLoaderHelperFactory.jcell_FACTORYNAME <- NULL
CustomLoaderHelperFactory.jclinitDone <- FALSE
CustomLoaderHelperFactory.jclinit <- function() {
    if (!CustomLoaderHelperFactory.jclinitDone) {
        CustomLoaderHelperFactory.jclinitDone <<- TRUE
        CustomLoaderHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.CustomLoaderHelper"
        CustomLoaderHelperFactory.jcell_FACTORYNAME <<- "CustomLoaderHelperFactory"
    }
    invisible(NULL)
}
CustomLoaderHelperFactory.jstatic_CLASSNAME <- function() { CustomLoaderHelperFactory.jclinit(); CustomLoaderHelperFactory.jcell_CLASSNAME }
CustomLoaderHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { CustomLoaderHelperFactory.jclinit(); CustomLoaderHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
CustomLoaderHelperFactory.jstatic_FACTORYNAME <- function() { CustomLoaderHelperFactory.jclinit(); CustomLoaderHelperFactory.jcell_FACTORYNAME }
CustomLoaderHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { CustomLoaderHelperFactory.jclinit(); CustomLoaderHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

CustomLoaderHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

CustomLoaderHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomLoaderHelperFactory.jfields(this)
    invisible(this)
}
CustomLoaderHelperFactory.jnew_0 <- function() { this <- JR.newObject(CustomLoaderHelperFactory.jclass); CustomLoaderHelperFactory.jinit_0(this); this }

CustomLoaderHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
        return(HelperFactory.jm_getInstance_5(abeClientInformation, CustomLoaderHelperFactory.jstatic_FACTORYNAME(), CustomLoaderHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(CustomLoaderHelperFactory.jclass, "jm_getInstance_2", CustomLoaderHelperFactory.jvm_getInstance_2)

CustomLoaderHelperFactory.jvm_getInstance_1 <- function(this, abeClientInformation) {
        return(HelperFactory.jm_getInstance_3(abeClientInformation, CustomLoaderHelperFactory.jstatic_FACTORYNAME(), CustomLoaderHelperFactory.jstatic_CLASSNAME()))
}
JR.defineMethod(CustomLoaderHelperFactory.jclass, "jm_getInstance_1", CustomLoaderHelperFactory.jvm_getInstance_1)



