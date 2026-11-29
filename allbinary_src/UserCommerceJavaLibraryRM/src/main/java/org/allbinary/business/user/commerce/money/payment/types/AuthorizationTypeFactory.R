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
# package org.allbinary.business.user.commerce.money.payment.types

AuthorizationTypeFactory.jclass <- JR.newClass("AuthorizationTypeFactory", function() JObject.jclass, function() list(),
    list(NONE = NULL, VOICE = NULL, RETINAL = NULL, IMAGE = NULL, DNA = NULL, PRINT = NULL, CHIP = NULL), FALSE)
AuthorizationTypeFactory.jcell_instance <- NULL
AuthorizationTypeFactory.jclinitDone <- FALSE
AuthorizationTypeFactory.jclinit <- function() {
    if (!AuthorizationTypeFactory.jclinitDone) {
        AuthorizationTypeFactory.jclinitDone <<- TRUE
        AuthorizationTypeFactory.jcell_instance <<- AuthorizationTypeFactory.jnew_0()
    }
    invisible(NULL)
}
AuthorizationTypeFactory.jstatic_instance <- function() { AuthorizationTypeFactory.jclinit(); AuthorizationTypeFactory.jcell_instance }
AuthorizationTypeFactory.jsetstatic_instance <- function(jvalue) { AuthorizationTypeFactory.jclinit(); AuthorizationTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AuthorizationTypeFactory.jfields <- function(this) {
    this$NONE <- AuthorizationType.jnew_1("None")
    this$VOICE <- AuthorizationType.jnew_1("Voice")
    this$RETINAL <- AuthorizationType.jnew_1("Retinal")
    this$IMAGE <- AuthorizationType.jnew_1("Image")
    this$DNA <- AuthorizationType.jnew_1("DNA")
    this$PRINT <- AuthorizationType.jnew_1("Print")
    this$CHIP <- AuthorizationType.jnew_1("Chip")
    invisible(NULL)
}
AuthorizationTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AuthorizationTypeFactory.jfields(this)
    invisible(this)
}
AuthorizationTypeFactory.jnew_0 <- function() { this <- JR.newObject(AuthorizationTypeFactory.jclass); AuthorizationTypeFactory.jinit_0(this); this }

AuthorizationTypeFactory.jm_getInstance_0 <- function() {
        return(AuthorizationTypeFactory.jstatic_instance())
}



