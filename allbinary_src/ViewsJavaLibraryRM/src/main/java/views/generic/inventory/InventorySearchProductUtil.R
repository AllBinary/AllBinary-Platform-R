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
# package views.generic.inventory

InventorySearchProductUtil.jclass <- JR.newClass("InventorySearchProductUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, ITEM_NOT_FOUND = NULL), FALSE)
InventorySearchProductUtil.jcell_instance <- NULL
InventorySearchProductUtil.jclinitDone <- FALSE
InventorySearchProductUtil.jclinit <- function() {
    if (!InventorySearchProductUtil.jclinitDone) {
        InventorySearchProductUtil.jclinitDone <<- TRUE
        InventorySearchProductUtil.jcell_instance <<- InventorySearchProductUtil.jnew_0()
    }
    invisible(NULL)
}
InventorySearchProductUtil.jstatic_instance <- function() { InventorySearchProductUtil.jclinit(); InventorySearchProductUtil.jcell_instance }
InventorySearchProductUtil.jsetstatic_instance <- function(jvalue) { InventorySearchProductUtil.jclinit(); InventorySearchProductUtil.jcell_instance <<- jvalue; invisible(jvalue) }

InventorySearchProductUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$ITEM_NOT_FOUND <- "Item Not Found."
    invisible(NULL)
}
InventorySearchProductUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventorySearchProductUtil.jfields(this)
    invisible(this)
}
InventorySearchProductUtil.jnew_0 <- function() { this <- JR.newObject(InventorySearchProductUtil.jclass); InventorySearchProductUtil.jinit_0(this); this }

InventorySearchProductUtil.jm_getInstance_0 <- function() {
        return(InventorySearchProductUtil.jstatic_instance())
}

InventorySearchProductUtil.jvm_getProduct_3 <- function(this, abeClientInformation, searchRequest, product) {
        jcaught1 <- tryCatch({
            inventoryEntityInterface <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
            itemInterface <- JR.send(inventoryEntityInterface, "jm_getItem_1", product)
            if (!is.null(itemInterface)) {
                viewDocumentInterface <- TransformStoreDocumentFactory.jm_getInstance_1(searchRequest)
                JR.send(JR.send(viewDocumentInterface, "jm_getBaseNode_0"), "jm_appendChild_1", JR.send(BasicItemView.jnew_2(itemInterface, BasicArrayListD.jnew_0()), "jm_toXmlNode_1", JR.send(viewDocumentInterface, "jm_getDoc_0")))
                success <- XmlDocumentHelper.jm_toString_1(JR.send(viewDocumentInterface, "jm_getDoc_0"))
                outputStr <- JR.send(StoreTransformer.jnew_2(abeClientInformation, TransformInfoHttpSearch.jnew_1(searchRequest)), "jm_translate_1", success)
                return(outputStr)
            } else {
                return(this$ITEM_NOT_FOUND)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRODUCTSEARCHLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "getProduct", e)
            }
            JR.throw(Exception.jnew_1("Failed to getProduct"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventorySearchProductUtil.jclass, "jm_getProduct_3", InventorySearchProductUtil.jvm_getProduct_3)



