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

StoreFrontHelper.jclass <- JR.newClass("StoreFrontHelper", function() TagHelper.jclass, function() list(),
    list(storeFrontInterface = NULL, currentLocation = NULL, currentHomeLocation = NULL), FALSE)
StoreFrontHelper.jclinitDone <- FALSE
StoreFrontHelper.jclinit <- function() {
    if (!StoreFrontHelper.jclinitDone) {
        StoreFrontHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreFrontHelper.jinit_2 <- function(this, hashMap, pageContext) {
    TagHelper.jinit_0(this)
    StoreFrontHelper.jfields(this)
        storeName <- JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!is.null(storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
            this$currentLocation <- JR.send(Replace.jnew_2(JR.get(CommonSeps.jm_getInstance_0(), "SPACE"), "%20"), "jm_all_1", JR.concat(JR.str(JR.send(this$storeFrontInterface, "jm_getCurrentHostName_0")), JR.str(JR.send(this$storeFrontInterface, "jm_getCurrentHostNamePath_0"))))
            this$currentHomeLocation <- JR.send(Replace.jnew_2(JR.get(CommonSeps.jm_getInstance_0(), "SPACE"), "%20"), "jm_all_1", JR.concat(JR.str(JR.send(this$storeFrontInterface, "jm_getCurrentHomeHostName_0")), JR.str(JR.send(this$storeFrontInterface, "jm_getCurrentHomeHostNamePath_0"))))
        } else {
            stringUtil <- StringUtil.jm_getInstance_0()
            this$storeFrontInterface <- StoreFront.jnew_0()
            this$currentLocation <- JR.get(stringUtil, "EMPTY_STRING")
            this$currentHomeLocation <- JR.get(stringUtil, "EMPTY_STRING")
        }
    invisible(this)
}
StoreFrontHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StoreFrontHelper.jclass); StoreFrontHelper.jinit_2(this, jp1, jp2); this }

StoreFrontHelper.jvm_getCurrentLocation_0 <- function(this) {
        return(this$currentLocation)
}
JR.defineMethod(StoreFrontHelper.jclass, "jm_getCurrentLocation_0", StoreFrontHelper.jvm_getCurrentLocation_0)

StoreFrontHelper.jvm_getCurrentHomeLocation_0 <- function(this) {
        return(this$currentHomeLocation)
}
JR.defineMethod(StoreFrontHelper.jclass, "jm_getCurrentHomeLocation_0", StoreFrontHelper.jvm_getCurrentHomeLocation_0)



