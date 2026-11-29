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

DownloadItemsRequestHelperFactory.jclass <- JR.newClass("DownloadItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
DownloadItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
DownloadItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
DownloadItemsRequestHelperFactory.jclinitDone <- FALSE
DownloadItemsRequestHelperFactory.jclinit <- function() {
    if (!DownloadItemsRequestHelperFactory.jclinitDone) {
        DownloadItemsRequestHelperFactory.jclinitDone <<- TRUE
        DownloadItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.DownloadItemsRequestHelper"
        DownloadItemsRequestHelperFactory.jcell_FACTORYNAME <<- "DownloadItemsRequestHelperFactory"
    }
    invisible(NULL)
}
DownloadItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { DownloadItemsRequestHelperFactory.jclinit(); DownloadItemsRequestHelperFactory.jcell_CLASSNAME }
DownloadItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { DownloadItemsRequestHelperFactory.jclinit(); DownloadItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
DownloadItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { DownloadItemsRequestHelperFactory.jclinit(); DownloadItemsRequestHelperFactory.jcell_FACTORYNAME }
DownloadItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { DownloadItemsRequestHelperFactory.jclinit(); DownloadItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

DownloadItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

DownloadItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DownloadItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
DownloadItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(DownloadItemsRequestHelperFactory.jclass); DownloadItemsRequestHelperFactory.jinit_0(this); this }

DownloadItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(DownloadItemsRequestHelperFactory.jstatic_FACTORYNAME(), DownloadItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(DownloadItemsRequestHelperFactory.jclass, "jm_getInstance_2", DownloadItemsRequestHelperFactory.jvm_getInstance_2)



