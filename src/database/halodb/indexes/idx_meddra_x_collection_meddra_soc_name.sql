create index halodb.idx_meddra_x_collection_meddra_soc_name on
    halodb.meddra_x_collection (
        meddra_soc_name
    );


-- sqlcl_snapshot {"hash":"f873fc27ec90b788d88a45e0cd88768a6ef2092a","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_MEDDRA_SOC_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_MEDDRA_SOC_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_SOC_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}