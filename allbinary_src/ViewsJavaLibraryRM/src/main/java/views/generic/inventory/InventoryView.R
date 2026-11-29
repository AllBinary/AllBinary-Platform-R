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

InventoryView.jclass <- JR.newClass("InventoryView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL), FALSE)
InventoryView.jclinitDone <- FALSE
InventoryView.jclinit <- function() {
    if (!InventoryView.jclinitDone) {
        InventoryView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InventoryView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        InventoryView.jfields(this)
    invisible(this)
}
InventoryView.jnew_1 <- function(jp1) { this <- JR.newObject(InventoryView.jclass); InventoryView.jinit_1(this, jp1); this }

InventoryView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Starting", this, "toXmlNode")
            }
            inventoryEntityInterface <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
            inventoryNode <- JR.send(document, "jm_createElement_1", InventoryData.jstatic_INVENTORY())
            itemVector <- JR.send(inventoryEntityInterface, "jm_getItems_1", StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")))
            JR.send(inventoryNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE(), JR.toString(JR.send(itemVector, "jm_size_0"))))
            size <- JR.send(itemVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                itemInterface <- JR.send(itemVector, "jm_get_1", index)
                if (!is.null(itemInterface)) {
                    node <- JR.send(BasicItemView.jnew_2(itemInterface, BasicArrayListD.jnew_0()), "jm_toXmlNode_1", document)
                    JR.send(inventoryNode, "jm_appendChild_1", node)
                } else {
                    JR.send(this$logUtil, "jm_putF_3", "Inventory", this, "toXmlNode")
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(inventoryNode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryView.jclass, "jm_toXmlNode_1", InventoryView.jvm_toXmlNode_1)

InventoryView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(InventoryView.jclass, "jm_addDomNodeInterfaces_0", InventoryView.jvm_addDomNodeInterfaces_0)

InventoryView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(InventoryView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view Inventory"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryView.jclass, "jm_view_0", InventoryView.jvm_view_0)



