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
# package org.allbinary.thirdparty.store

ThirdPartyStoreFactory.jclass <- JR.newClass("ThirdPartyStoreFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ThirdPartyStoreFactory.jcell_instance <- NULL
ThirdPartyStoreFactory.jclinitDone <- FALSE
ThirdPartyStoreFactory.jclinit <- function() {
    if (!ThirdPartyStoreFactory.jclinitDone) {
        ThirdPartyStoreFactory.jclinitDone <<- TRUE
        ThirdPartyStoreFactory.jcell_instance <<- NoThirdPartyStore.jnew_0()
    }
    invisible(NULL)
}
ThirdPartyStoreFactory.jstatic_instance <- function() { ThirdPartyStoreFactory.jclinit(); ThirdPartyStoreFactory.jcell_instance }
ThirdPartyStoreFactory.jsetstatic_instance <- function(jvalue) { ThirdPartyStoreFactory.jclinit(); ThirdPartyStoreFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ThirdPartyStoreFactory.jfields <- function(this) {
    invisible(NULL)
}

ThirdPartyStoreFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThirdPartyStoreFactory.jfields(this)
    invisible(this)
}
ThirdPartyStoreFactory.jnew_0 <- function() { this <- JR.newObject(ThirdPartyStoreFactory.jclass); ThirdPartyStoreFactory.jinit_0(this); this }

ThirdPartyStoreFactory.jm_getInstance_0 <- function() {
        return(ThirdPartyStoreFactory.jstatic_instance())
}



