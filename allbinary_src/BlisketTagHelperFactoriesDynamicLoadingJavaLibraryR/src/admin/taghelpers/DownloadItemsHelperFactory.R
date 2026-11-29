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

DownloadItemsHelperFactory.jclass <- JR.newClass("DownloadItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
DownloadItemsHelperFactory.jcell_CLASSNAME <- NULL
DownloadItemsHelperFactory.jcell_FACTORYNAME <- NULL
DownloadItemsHelperFactory.jclinitDone <- FALSE
DownloadItemsHelperFactory.jclinit <- function() {
    if (!DownloadItemsHelperFactory.jclinitDone) {
        DownloadItemsHelperFactory.jclinitDone <<- TRUE
        DownloadItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.DownloadItemsHelper"
        DownloadItemsHelperFactory.jcell_FACTORYNAME <<- "DownloadItemsHelperFactory"
    }
    invisible(NULL)
}
DownloadItemsHelperFactory.jstatic_CLASSNAME <- function() { DownloadItemsHelperFactory.jclinit(); DownloadItemsHelperFactory.jcell_CLASSNAME }
DownloadItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { DownloadItemsHelperFactory.jclinit(); DownloadItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
DownloadItemsHelperFactory.jstatic_FACTORYNAME <- function() { DownloadItemsHelperFactory.jclinit(); DownloadItemsHelperFactory.jcell_FACTORYNAME }
DownloadItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { DownloadItemsHelperFactory.jclinit(); DownloadItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

DownloadItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

DownloadItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DownloadItemsHelperFactory.jfields(this)
    invisible(this)
}
DownloadItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(DownloadItemsHelperFactory.jclass); DownloadItemsHelperFactory.jinit_0(this); this }

DownloadItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(DownloadItemsHelperFactory.jstatic_FACTORYNAME(), DownloadItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(DownloadItemsHelperFactory.jclass, "jm_getInstance_2", DownloadItemsHelperFactory.jvm_getInstance_2)



