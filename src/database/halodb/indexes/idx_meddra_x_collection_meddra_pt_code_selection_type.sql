create index halodb.idx_meddra_x_collection_meddra_pt_code_selection_type on
    halodb.meddra_x_collection (
        meddra_pt_code,
        selection_type
    );


-- sqlcl_snapshot {"hash":"ab2e5b274af16784cf6daefb83f19b520ae978ef","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_MEDDRA_PT_CODE_SELECTION_TYPE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_MEDDRA_PT_CODE_SELECTION_TYPE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_PT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SELECTION_TYPE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}