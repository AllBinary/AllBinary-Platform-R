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

ThirdPartyMessageFactory.jclass <- JR.newClass("ThirdPartyMessageFactory", function() JObject.jclass, function() list(),
    list(AUTHORIZED = NULL, NOT_AUTHORIZED = NULL, LINKAGE_ERROR = NULL), FALSE)
ThirdPartyMessageFactory.jcell_instance <- NULL
ThirdPartyMessageFactory.jclinitDone <- FALSE
ThirdPartyMessageFactory.jclinit <- function() {
    if (!ThirdPartyMessageFactory.jclinitDone) {
        ThirdPartyMessageFactory.jclinitDone <<- TRUE
        ThirdPartyMessageFactory.jcell_instance <<- ThirdPartyMessageFactory.jnew_0()
    }
    invisible(NULL)
}
ThirdPartyMessageFactory.jstatic_instance <- function() { ThirdPartyMessageFactory.jclinit(); ThirdPartyMessageFactory.jcell_instance }
ThirdPartyMessageFactory.jsetstatic_instance <- function(jvalue) { ThirdPartyMessageFactory.jclinit(); ThirdPartyMessageFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ThirdPartyMessageFactory.jfields <- function(this) {
    this$AUTHORIZED <- "Authorized"
    this$NOT_AUTHORIZED <- "Not Authorized"
    this$LINKAGE_ERROR <- "Linkage Error"
    invisible(NULL)
}
ThirdPartyMessageFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThirdPartyMessageFactory.jfields(this)
    invisible(this)
}
ThirdPartyMessageFactory.jnew_0 <- function() { this <- JR.newObject(ThirdPartyMessageFactory.jclass); ThirdPartyMessageFactory.jinit_0(this); this }

ThirdPartyMessageFactory.jm_getInstance_0 <- function() {
        return(ThirdPartyMessageFactory.jstatic_instance())
}



