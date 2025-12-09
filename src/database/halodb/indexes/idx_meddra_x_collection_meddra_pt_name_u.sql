create index halodb.idx_meddra_x_collection_meddra_pt_name_u on
    halodb.meddra_x_collection ( upper(meddra_pt_name) );


-- sqlcl_snapshot {"hash":"fa43b7293c54a4b8ce116b4ada19cae441b49d6e","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_MEDDRA_PT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_MEDDRA_PT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"MEDDRA_PT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}