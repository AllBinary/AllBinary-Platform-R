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

SearchParams.jclass <- JR.newClass("SearchParams", function() JObject.jclass, function() list(),
    list(columnsAndSearchValues = NULL, order = NULL, sortBy = NULL, listLength = NULL, startPage = NULL, endPage = NULL), FALSE)
SearchParams.jclinitDone <- FALSE
SearchParams.jclinit <- function() {
    if (!SearchParams.jclinitDone) {
        SearchParams.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SearchParams.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SearchParams.jinit_1 <- function(this, request) {
    JObject.jinit_0(this)
    SearchParams.jfields(this)
        this$columnsAndSearchValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(this, "jm_setLength_1", JR.send(request, "jm_getParameter_1", SearchData.jstatic_LENGTH()))
        JR.send(this, "jm_setOrder_1", JR.send(request, "jm_getParameter_1", SearchData.jstatic_ORDER()))
        page <- JR.send(request, "jm_getParameter_1", SearchData.jstatic_PAGE())
        JR.send(this, "jm_setStartPage_1", page)
        JR.send(this, "jm_setEndPage_1", page)
        JR.send(this, "jm_setSortBy_1", JR.send(request, "jm_getParameter_1", SearchData.jstatic_SORTBY()))
        index <- 0
        columnName <- JR.send(request, "jm_getParameter_1", JR.concat(JR.str(SearchData.jstatic_COLUMNNAME()), "[0]"))
        columnValue <- JR.send(request, "jm_getParameter_1", JR.concat(JR.str(SearchData.jstatic_COLUMNVALUE()), "[0]"))
        while (!is.null(columnName)) {
            JR.send(this, "jm_add_2", columnName, columnValue)
            index <- JR.i32(index + 1)
            columnName <- JR.send(request, "jm_getParameter_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(SearchData.jstatic_COLUMNNAME()), "[")), JR.str(index))), "]"))
            columnValue <- JR.send(request, "jm_getParameter_1", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(SearchData.jstatic_COLUMNVALUE()), "[")), JR.str(index))), "]"))
        }
    invisible(this)
}
SearchParams.jnew_1 <- function(jp1) { this <- JR.newObject(SearchParams.jclass); SearchParams.jinit_1(this, jp1); this }

SearchParams.jvm_add_2 <- function(this, column, value) {
        JR.send(this$columnsAndSearchValues, "jm_put_2", column, value)
}
JR.defineMethod(SearchParams.jclass, "jm_add_2", SearchParams.jvm_add_2)

SearchParams.jvm_setOrder_1 <- function(this, value) {
        this$order <- value
}
JR.defineMethod(SearchParams.jclass, "jm_setOrder_1", SearchParams.jvm_setOrder_1)

SearchParams.jvm_setSortBy_1 <- function(this, value) {
        this$sortBy <- value
}
JR.defineMethod(SearchParams.jclass, "jm_setSortBy_1", SearchParams.jvm_setSortBy_1)

SearchParams.jvm_setLength_1 <- function(this, value) {
        this$listLength <- value
}
JR.defineMethod(SearchParams.jclass, "jm_setLength_1", SearchParams.jvm_setLength_1)

SearchParams.jvm_setStartPage_1 <- function(this, value) {
        this$startPage <- value
}
JR.defineMethod(SearchParams.jclass, "jm_setStartPage_1", SearchParams.jvm_setStartPage_1)

SearchParams.jvm_setEndPage_1 <- function(this, value) {
        this$endPage <- value
}
JR.defineMethod(SearchParams.jclass, "jm_setEndPage_1", SearchParams.jvm_setEndPage_1)

SearchParams.jvm_get_0 <- function(this) {
        return(this$columnsAndSearchValues)
}
JR.defineMethod(SearchParams.jclass, "jm_get_0", SearchParams.jvm_get_0)

SearchParams.jvm_getOrder_0 <- function(this) {
        return(this$order)
}
JR.defineMethod(SearchParams.jclass, "jm_getOrder_0", SearchParams.jvm_getOrder_0)

SearchParams.jvm_getSortBy_0 <- function(this) {
        return(this$sortBy)
}
JR.defineMethod(SearchParams.jclass, "jm_getSortBy_0", SearchParams.jvm_getSortBy_0)

SearchParams.jvm_getLength_0 <- function(this) {
        return(this$listLength)
}
JR.defineMethod(SearchParams.jclass, "jm_getLength_0", SearchParams.jvm_getLength_0)

SearchParams.jvm_getLengthInt_0 <- function(this) {
        if (!is.null(this$listLength)) {
            return(this$listLength)
        } else {
            return(0)
        }
}
JR.defineMethod(SearchParams.jclass, "jm_getLengthInt_0", SearchParams.jvm_getLengthInt_0)

SearchParams.jvm_getStartPage_0 <- function(this) {
        return(this$startPage)
}
JR.defineMethod(SearchParams.jclass, "jm_getStartPage_0", SearchParams.jvm_getStartPage_0)

SearchParams.jvm_getEndPage_0 <- function(this) {
        return(this$endPage)
}
JR.defineMethod(SearchParams.jclass, "jm_getEndPage_0", SearchParams.jvm_getEndPage_0)

SearchParams.jvm_getStartPageInt_0 <- function(this) {
        if (!is.null(this$startPage)) {
            return(this$startPage)
        } else {
            return(0)
        }
}
JR.defineMethod(SearchParams.jclass, "jm_getStartPageInt_0", SearchParams.jvm_getStartPageInt_0)

SearchParams.jvm_getEndPageInt_0 <- function(this) {
        if (!is.null(this$endPage)) {
            return(this$endPage)
        } else {
            return(0)
        }
}
JR.defineMethod(SearchParams.jclass, "jm_getEndPageInt_0", SearchParams.jvm_getEndPageInt_0)

SearchParams.jvm_getParamsNode_1 <- function(this, document) {
        paramsNode <- ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_PARAMS(), SearchData.jstatic_PARAMS())
        JR.send(paramsNode, "jm_appendChild_1", JR.send(this, "jm_getFieldsNode_1", document))
        JR.send(paramsNode, "jm_appendChild_1", JR.send(this, "jm_getOrderNode_1", document))
        JR.send(paramsNode, "jm_appendChild_1", JR.send(this, "jm_getSortByNode_1", document))
        JR.send(paramsNode, "jm_appendChild_1", JR.send(this, "jm_getLengthNode_1", document))
        return(paramsNode)
}
JR.defineMethod(SearchParams.jclass, "jm_getParamsNode_1", SearchParams.jvm_getParamsNode_1)

SearchParams.jvm_getFieldsNode_1 <- function(this, document) {
        fieldsNode <- ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_FIELDS(), JR.toString(JR.send(this$columnsAndSearchValues, "jm_size_0")))
        set <- JR.send(this$columnsAndSearchValues, "jm_keySet_0")
        searchValueArray <- JR.send(set, "jm_toArray_0")
        size <- JR.alength(searchValueArray)
        {
            index <- 0
            while (index < size) {
            key <- JR.aget(searchValueArray, index)
            searchValue <- JR.send(this$columnsAndSearchValues, "jm_get_1", key)
            JR.send(fieldsNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_4(document, SearchData.jstatic_FIELD(), key, ToDomHelper.jm_convertNull_1(searchValue)))
                index <- JR.i32(index + 1)
            }
        }
        return(fieldsNode)
}
JR.defineMethod(SearchParams.jclass, "jm_getFieldsNode_1", SearchParams.jvm_getFieldsNode_1)

SearchParams.jvm_getOrderNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_ORDER(), ToDomHelper.jm_convertNull_1(JR.send(this, "jm_getOrder_0"))))
}
JR.defineMethod(SearchParams.jclass, "jm_getOrderNode_1", SearchParams.jvm_getOrderNode_1)

SearchParams.jvm_getSortByNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_SORTBY(), ToDomHelper.jm_convertNull_1(JR.send(this, "jm_getSortBy_0"))))
}
JR.defineMethod(SearchParams.jclass, "jm_getSortByNode_1", SearchParams.jvm_getSortByNode_1)

SearchParams.jvm_getLengthNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createNameValueNodes_3(document, SearchData.jstatic_LENGTH(), ToDomHelper.jm_convertNull_1(JR.send(this, "jm_getLength_0"))))
}
JR.defineMethod(SearchParams.jclass, "jm_getLengthNode_1", SearchParams.jvm_getLengthNode_1)



