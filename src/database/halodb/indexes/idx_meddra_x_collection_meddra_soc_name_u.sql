create index halodb.idx_meddra_x_collection_meddra_soc_name_u on
    halodb.meddra_x_collection ( upper(meddra_soc_name) );


-- sqlcl_snapshot {"hash":"d5a6769b3db67c1905daf9861191eaa3cab03a1a","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_MEDDRA_SOC_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_MEDDRA_SOC_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"MEDDRA_SOC_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}