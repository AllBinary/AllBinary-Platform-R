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

BasicTextEmailHelper.jclass <- JR.newClass("BasicTextEmailHelper", function() TagHelper.jclass, function() list(),
    list(abeClientInformation = NULL, hashMap = NULL, pageContext = NULL), FALSE)
BasicTextEmailHelper.jclinitDone <- FALSE
BasicTextEmailHelper.jclinit <- function() {
    if (!BasicTextEmailHelper.jclinitDone) {
        BasicTextEmailHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTextEmailHelper.jfields <- function(this) {
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicTextEmailHelper.jinit_2 <- function(this, hashMap, pageContext) {
    TagHelper.jinit_0(this)
    BasicTextEmailHelper.jfields(this)
        this$pageContext <- pageContext
        this$hashMap <- hashMap
    invisible(this)
}
BasicTextEmailHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicTextEmailHelper.jclass); BasicTextEmailHelper.jinit_2(this, jp1, jp2); this }

BasicTextEmailHelper.jvm_send_0 <- function(this) {
        adminEmailSubject <- JR.send(this$hashMap, "jm_get_1", "Subject")
        adminEmailTextBody <- JR.send(this$hashMap, "jm_get_1", "Body")
        adminBasicEmailInfo <- AdminEmailInfo.jnew_2(adminEmailSubject, adminEmailTextBody)
        adminEmailInfo <- EmailInfo.jnew_1(adminBasicEmailInfo)
        adminUserEmailEventHandler <- JR.send(AdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, UserEmailEventNameData.jstatic_INSTALLER())
        JR.send(adminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_INSTALLER(), adminEmailInfo)
}
JR.defineMethod(BasicTextEmailHelper.jclass, "jm_send_0", BasicTextEmailHelper.jvm_send_0)



