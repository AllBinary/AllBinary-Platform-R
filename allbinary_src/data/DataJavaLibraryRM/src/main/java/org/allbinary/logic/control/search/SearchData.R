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
# package org.allbinary.logic.control.search

SearchData.jclass <- JR.newClass("SearchData", function() JObject.jclass, function() list(),
    list(), FALSE)
SearchData.jcell_TOTAL_NUMBER_PAGES <- NULL
SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE <- NULL
SearchData.jcell_TOTAL_NUMBER_ITEMS <- NULL
SearchData.jcell_DEFAULT_PAGE_LENGTH <- 0
SearchData.jcell_GENERATESTATICPAGES <- NULL
SearchData.jcell_SEARCHBYSUMMARY <- NULL
SearchData.jcell_SEARCHBYDESCRIPTION <- NULL
SearchData.jcell_SEARCHBYCATEGORY <- NULL
SearchData.jcell_SEARCHCATEGORIES <- NULL
SearchData.jcell_FILENAME <- NULL
SearchData.jcell_COLUMNNAME <- NULL
SearchData.jcell_COLUMNVALUE <- NULL
SearchData.jcell_PARAMS <- NULL
SearchData.jcell_LENGTH <- NULL
SearchData.jcell_ORDER <- NULL
SearchData.jcell_PAGE <- NULL
SearchData.jcell_FIELDS <- NULL
SearchData.jcell_FIELD <- NULL
SearchData.jcell_SORTBY <- NULL
SearchData.jcell_TYPE <- NULL
SearchData.jcell_PAGE_INFO <- NULL
SearchData.jcell_SEARCH <- NULL
SearchData.jcell_MAKEPUBLIC <- NULL
SearchData.jclinitDone <- FALSE
SearchData.jclinit <- function() {
    if (!SearchData.jclinitDone) {
        SearchData.jclinitDone <<- TRUE
        SearchData.jcell_TOTAL_NUMBER_PAGES <<- "SEARCHDATA_TOTALNUMBEROFPAGES"
        SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE <<- "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"
        SearchData.jcell_TOTAL_NUMBER_ITEMS <<- "SEARCHDATA_TOTALNUMBEROFITEMS"
        SearchData.jcell_DEFAULT_PAGE_LENGTH <<- 10
        SearchData.jcell_GENERATESTATICPAGES <<- "Generate Static Pages"
        SearchData.jcell_SEARCHBYSUMMARY <<- "Search By Summary"
        SearchData.jcell_SEARCHBYDESCRIPTION <<- "Search By Description"
        SearchData.jcell_SEARCHBYCATEGORY <<- "Search By Category"
        SearchData.jcell_SEARCHCATEGORIES <<- "Search Categories"
        SearchData.jcell_FILENAME <<- "SEARCHDATA_BASEFILENAME"
        SearchData.jcell_COLUMNNAME <<- "COLUMN_NAME"
        SearchData.jcell_COLUMNVALUE <<- "COLUMN_VALUE"
        SearchData.jcell_PARAMS <<- "SEARCHDATA_PARAMS"
        SearchData.jcell_LENGTH <<- "SEARCHDATA_LENGTH"
        SearchData.jcell_ORDER <<- "SEARCHDATA_ORDER"
        SearchData.jcell_PAGE <<- "SEARCHDATA_PAGE"
        SearchData.jcell_FIELDS <<- "SEARCHDATA_FIELDS"
        SearchData.jcell_FIELD <<- "SEARCHDATA_FIELD"
        SearchData.jcell_SORTBY <<- "SEARCHDATA_SORTBY"
        SearchData.jcell_TYPE <<- "SEARCHDATA_TYPE"
        SearchData.jcell_PAGE_INFO <<- "pageInfo"
        SearchData.jcell_SEARCH <<- "search"
        SearchData.jcell_MAKEPUBLIC <<- "Make Public"
    }
    invisible(NULL)
}
SearchData.jstatic_TOTAL_NUMBER_PAGES <- function() { SearchData.jclinit(); SearchData.jcell_TOTAL_NUMBER_PAGES }
SearchData.jsetstatic_TOTAL_NUMBER_PAGES <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_TOTAL_NUMBER_PAGES <<- jvalue; invisible(jvalue) }
SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE <- function() { SearchData.jclinit(); SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE }
SearchData.jsetstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE <<- jvalue; invisible(jvalue) }
SearchData.jstatic_TOTAL_NUMBER_ITEMS <- function() { SearchData.jclinit(); SearchData.jcell_TOTAL_NUMBER_ITEMS }
SearchData.jsetstatic_TOTAL_NUMBER_ITEMS <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_TOTAL_NUMBER_ITEMS <<- jvalue; invisible(jvalue) }
SearchData.jstatic_DEFAULT_PAGE_LENGTH <- function() { SearchData.jclinit(); SearchData.jcell_DEFAULT_PAGE_LENGTH }
SearchData.jsetstatic_DEFAULT_PAGE_LENGTH <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_DEFAULT_PAGE_LENGTH <<- jvalue; invisible(jvalue) }
SearchData.jstatic_GENERATESTATICPAGES <- function() { SearchData.jclinit(); SearchData.jcell_GENERATESTATICPAGES }
SearchData.jsetstatic_GENERATESTATICPAGES <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_GENERATESTATICPAGES <<- jvalue; invisible(jvalue) }
SearchData.jstatic_SEARCHBYSUMMARY <- function() { SearchData.jclinit(); SearchData.jcell_SEARCHBYSUMMARY }
SearchData.jsetstatic_SEARCHBYSUMMARY <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_SEARCHBYSUMMARY <<- jvalue; invisible(jvalue) }
SearchData.jstatic_SEARCHBYDESCRIPTION <- function() { SearchData.jclinit(); SearchData.jcell_SEARCHBYDESCRIPTION }
SearchData.jsetstatic_SEARCHBYDESCRIPTION <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_SEARCHBYDESCRIPTION <<- jvalue; invisible(jvalue) }
SearchData.jstatic_SEARCHBYCATEGORY <- function() { SearchData.jclinit(); SearchData.jcell_SEARCHBYCATEGORY }
SearchData.jsetstatic_SEARCHBYCATEGORY <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_SEARCHBYCATEGORY <<- jvalue; invisible(jvalue) }
SearchData.jstatic_SEARCHCATEGORIES <- function() { SearchData.jclinit(); SearchData.jcell_SEARCHCATEGORIES }
SearchData.jsetstatic_SEARCHCATEGORIES <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_SEARCHCATEGORIES <<- jvalue; invisible(jvalue) }
SearchData.jstatic_FILENAME <- function() { SearchData.jclinit(); SearchData.jcell_FILENAME }
SearchData.jsetstatic_FILENAME <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_FILENAME <<- jvalue; invisible(jvalue) }
SearchData.jstatic_COLUMNNAME <- function() { SearchData.jclinit(); SearchData.jcell_COLUMNNAME }
SearchData.jsetstatic_COLUMNNAME <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_COLUMNNAME <<- jvalue; invisible(jvalue) }
SearchData.jstatic_COLUMNVALUE <- function() { SearchData.jclinit(); SearchData.jcell_COLUMNVALUE }
SearchData.jsetstatic_COLUMNVALUE <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_COLUMNVALUE <<- jvalue; invisible(jvalue) }
SearchData.jstatic_PARAMS <- function() { SearchData.jclinit(); SearchData.jcell_PARAMS }
SearchData.jsetstatic_PARAMS <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_PARAMS <<- jvalue; invisible(jvalue) }
SearchData.jstatic_LENGTH <- function() { SearchData.jclinit(); SearchData.jcell_LENGTH }
SearchData.jsetstatic_LENGTH <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_LENGTH <<- jvalue; invisible(jvalue) }
SearchData.jstatic_ORDER <- function() { SearchData.jclinit(); SearchData.jcell_ORDER }
SearchData.jsetstatic_ORDER <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_ORDER <<- jvalue; invisible(jvalue) }
SearchData.jstatic_PAGE <- function() { SearchData.jclinit(); SearchData.jcell_PAGE }
SearchData.jsetstatic_PAGE <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_PAGE <<- jvalue; invisible(jvalue) }
SearchData.jstatic_FIELDS <- function() { SearchData.jclinit(); SearchData.jcell_FIELDS }
SearchData.jsetstatic_FIELDS <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_FIELDS <<- jvalue; invisible(jvalue) }
SearchData.jstatic_FIELD <- function() { SearchData.jclinit(); SearchData.jcell_FIELD }
SearchData.jsetstatic_FIELD <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_FIELD <<- jvalue; invisible(jvalue) }
SearchData.jstatic_SORTBY <- function() { SearchData.jclinit(); SearchData.jcell_SORTBY }
SearchData.jsetstatic_SORTBY <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_SORTBY <<- jvalue; invisible(jvalue) }
SearchData.jstatic_TYPE <- function() { SearchData.jclinit(); SearchData.jcell_TYPE }
SearchData.jsetstatic_TYPE <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_TYPE <<- jvalue; invisible(jvalue) }
SearchData.jstatic_PAGE_INFO <- function() { SearchData.jclinit(); SearchData.jcell_PAGE_INFO }
SearchData.jsetstatic_PAGE_INFO <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_PAGE_INFO <<- jvalue; invisible(jvalue) }
SearchData.jstatic_SEARCH <- function() { SearchData.jclinit(); SearchData.jcell_SEARCH }
SearchData.jsetstatic_SEARCH <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_SEARCH <<- jvalue; invisible(jvalue) }
SearchData.jstatic_MAKEPUBLIC <- function() { SearchData.jclinit(); SearchData.jcell_MAKEPUBLIC }
SearchData.jsetstatic_MAKEPUBLIC <- function(jvalue) { SearchData.jclinit(); SearchData.jcell_MAKEPUBLIC <<- jvalue; invisible(jvalue) }

SearchData.jfields <- function(this) {
    invisible(NULL)
}

SearchData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SearchData.jfields(this)
    invisible(this)
}
SearchData.jnew_0 <- function() { this <- JR.newObject(SearchData.jclass); SearchData.jinit_0(this); this }



