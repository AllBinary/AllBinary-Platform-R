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
# package org.allbinary.business.user.commerce.inventory.basket

BasketData.jclass <- JR.newClass("BasketData", function() JObject.jclass, function() list(),
    list(), FALSE)
BasketData.jcell_BASKET <- NULL
BasketData.jcell_NAME <- NULL
BasketData.jcell_BASKETREVIEW <- NULL
BasketData.jcell_TOTALWEIGHT <- NULL
BasketData.jcell_ITEMTOTAL <- NULL
BasketData.jcell_ITEMTOTALINBASKET <- NULL
BasketData.jcell_SUBTOTAL <- NULL
BasketData.jcell_ISEMPTY <- NULL
BasketData.jcell_INSERT <- NULL
BasketData.jcell_DELETE <- NULL
BasketData.jcell_ADJUST <- NULL
BasketData.jclinitDone <- FALSE
BasketData.jclinit <- function() {
    if (!BasketData.jclinitDone) {
        BasketData.jclinitDone <<- TRUE
        BasketData.jcell_BASKET <<- "BASKET"
        BasketData.jcell_NAME <<- "NAME"
        BasketData.jcell_BASKETREVIEW <<- "BASKET_REVIEW"
        BasketData.jcell_TOTALWEIGHT <<- "BASKET_TOTALWEIGTH"
        BasketData.jcell_ITEMTOTAL <<- "BASKET_ITEMTOTAL"
        BasketData.jcell_ITEMTOTALINBASKET <<- "BASKET_ITEMTOTALINBASKET"
        BasketData.jcell_SUBTOTAL <<- "BASKET_SUBTOTAL"
        BasketData.jcell_ISEMPTY <<- "BASKET_ISEMPTY"
        BasketData.jcell_INSERT <<- "BASKET_INSERT"
        BasketData.jcell_DELETE <<- "BASKET_DELETE"
        BasketData.jcell_ADJUST <<- "BASKET_ADJUST"
    }
    invisible(NULL)
}
BasketData.jstatic_BASKET <- function() { BasketData.jclinit(); BasketData.jcell_BASKET }
BasketData.jsetstatic_BASKET <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_BASKET <<- jvalue; invisible(jvalue) }
BasketData.jstatic_NAME <- function() { BasketData.jclinit(); BasketData.jcell_NAME }
BasketData.jsetstatic_NAME <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_NAME <<- jvalue; invisible(jvalue) }
BasketData.jstatic_BASKETREVIEW <- function() { BasketData.jclinit(); BasketData.jcell_BASKETREVIEW }
BasketData.jsetstatic_BASKETREVIEW <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_BASKETREVIEW <<- jvalue; invisible(jvalue) }
BasketData.jstatic_TOTALWEIGHT <- function() { BasketData.jclinit(); BasketData.jcell_TOTALWEIGHT }
BasketData.jsetstatic_TOTALWEIGHT <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_TOTALWEIGHT <<- jvalue; invisible(jvalue) }
BasketData.jstatic_ITEMTOTAL <- function() { BasketData.jclinit(); BasketData.jcell_ITEMTOTAL }
BasketData.jsetstatic_ITEMTOTAL <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_ITEMTOTAL <<- jvalue; invisible(jvalue) }
BasketData.jstatic_ITEMTOTALINBASKET <- function() { BasketData.jclinit(); BasketData.jcell_ITEMTOTALINBASKET }
BasketData.jsetstatic_ITEMTOTALINBASKET <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_ITEMTOTALINBASKET <<- jvalue; invisible(jvalue) }
BasketData.jstatic_SUBTOTAL <- function() { BasketData.jclinit(); BasketData.jcell_SUBTOTAL }
BasketData.jsetstatic_SUBTOTAL <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_SUBTOTAL <<- jvalue; invisible(jvalue) }
BasketData.jstatic_ISEMPTY <- function() { BasketData.jclinit(); BasketData.jcell_ISEMPTY }
BasketData.jsetstatic_ISEMPTY <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_ISEMPTY <<- jvalue; invisible(jvalue) }
BasketData.jstatic_INSERT <- function() { BasketData.jclinit(); BasketData.jcell_INSERT }
BasketData.jsetstatic_INSERT <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_INSERT <<- jvalue; invisible(jvalue) }
BasketData.jstatic_DELETE <- function() { BasketData.jclinit(); BasketData.jcell_DELETE }
BasketData.jsetstatic_DELETE <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_DELETE <<- jvalue; invisible(jvalue) }
BasketData.jstatic_ADJUST <- function() { BasketData.jclinit(); BasketData.jcell_ADJUST }
BasketData.jsetstatic_ADJUST <- function(jvalue) { BasketData.jclinit(); BasketData.jcell_ADJUST <<- jvalue; invisible(jvalue) }

BasketData.jfields <- function(this) {
    invisible(NULL)
}

BasketData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasketData.jfields(this)
    invisible(this)
}
BasketData.jnew_0 <- function() { this <- JR.newObject(BasketData.jclass); BasketData.jinit_0(this); this }



