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
# package bundle.input.automation

ServiceReferenceMap.jclass <- JR.newClass("ServiceReferenceMap", function() JObject.jclass, function() list(Map.jclass),
    list(serviceReference = NULL), FALSE)
ServiceReferenceMap.jclinitDone <- FALSE
ServiceReferenceMap.jclinit <- function() {
    if (!ServiceReferenceMap.jclinitDone) {
        ServiceReferenceMap.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ServiceReferenceMap.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ServiceReferenceMap.jinit_1 <- function(this, serviceReference) {
    JObject.jinit_0(this)
    ServiceReferenceMap.jfields(this)
        this$serviceReference <- serviceReference
    invisible(this)
}
ServiceReferenceMap.jnew_1 <- function(jp1) { this <- JR.newObject(ServiceReferenceMap.jclass); ServiceReferenceMap.jinit_1(this, jp1); this }

ServiceReferenceMap.jvm_size_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_size_0", ServiceReferenceMap.jvm_size_0)

ServiceReferenceMap.jvm_isEmpty_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_isEmpty_0", ServiceReferenceMap.jvm_isEmpty_0)

ServiceReferenceMap.jvm_containsKey_1 <- function(this, key) {
        return(FALSE)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_containsKey_1", ServiceReferenceMap.jvm_containsKey_1)

ServiceReferenceMap.jvm_containsValue_1 <- function(this, value) {
        return(FALSE)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_containsValue_1", ServiceReferenceMap.jvm_containsValue_1)

ServiceReferenceMap.jvm_get_1 <- function(this, key) {
        return(JR.send(this$serviceReference, "jm_getProperty_1", key))
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_get_1", ServiceReferenceMap.jvm_get_1)

ServiceReferenceMap.jvm_put_2 <- function(this, key, value) {
        return(NULL)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_put_2", ServiceReferenceMap.jvm_put_2)

ServiceReferenceMap.jvm_remove_1 <- function(this, key) {
        return(NULL)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_remove_1", ServiceReferenceMap.jvm_remove_1)

ServiceReferenceMap.jvm_putAll_1 <- function(this, m) {
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_putAll_1", ServiceReferenceMap.jvm_putAll_1)

ServiceReferenceMap.jvm_clear_0 <- function(this) {
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_clear_0", ServiceReferenceMap.jvm_clear_0)

ServiceReferenceMap.jvm_keySet_0 <- function(this) {
        keyStringArray <- JR.send(this$serviceReference, "jm_getPropertyKeys_0")
        return(NULL)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_keySet_0", ServiceReferenceMap.jvm_keySet_0)

ServiceReferenceMap.jvm_values_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_values_0", ServiceReferenceMap.jvm_values_0)

ServiceReferenceMap.jvm_entrySet_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ServiceReferenceMap.jclass, "jm_entrySet_0", ServiceReferenceMap.jvm_entrySet_0)

ServiceReferenceMap.jm_toString_1 <- function(map) {
        stringBuffer <- StringMaker.jnew_0()
        return(JR.toString(stringBuffer))
}



