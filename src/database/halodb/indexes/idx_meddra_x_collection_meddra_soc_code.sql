create index halodb.idx_meddra_x_collection_meddra_soc_code on
    halodb.meddra_x_collection (
        meddra_soc_code
    );


-- sqlcl_snapshot {"hash":"de84bbae1d72aedeefef13dfb49238e4d4e0d87b","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_MEDDRA_SOC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_MEDDRA_SOC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}