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

PaymentProcessHelper.jclass <- JR.newClass("PaymentProcessHelper", function() TagHelper.jclass, function() list(),
    list(paymentProcessorComponent = NULL), FALSE)
PaymentProcessHelper.jclinitDone <- FALSE
PaymentProcessHelper.jclinit <- function() {
    if (!PaymentProcessHelper.jclinitDone) {
        PaymentProcessHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentProcessHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaymentProcessHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    TagHelper.jinit_0(this)
    PaymentProcessHelper.jfields(this)
        transformInfoInterface <- TransformInfoHttpFactory.jm_getInstance_2(propertiesHashMap, pageContext)
        this$paymentProcessorComponent <- PaymentProcessorComponent.jnew_1(transformInfoInterface)
    invisible(this)
}
PaymentProcessHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PaymentProcessHelper.jclass); PaymentProcessHelper.jinit_2(this, jp1, jp2); this }

PaymentProcessHelper.jvm_process_0 <- function(this) {
        return(JR.send(this$paymentProcessorComponent, "jm_view_0"))
}
JR.defineMethod(PaymentProcessHelper.jclass, "jm_process_0", PaymentProcessHelper.jvm_process_0)



