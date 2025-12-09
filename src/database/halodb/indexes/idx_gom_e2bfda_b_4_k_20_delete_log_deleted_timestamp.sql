create index halodb.idx_gom_e2bfda_b_4_k_20_delete_log_deleted_timestamp on
    halodb.gom_e2bfda_b_4_k_20_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"2f311ec39118ee389fe63390e6e5caadd23ec59a","type":"INDEX","name":"IDX_GOM_E2BFDA_B_4_K_20_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BFDA_B_4_K_20_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BFDA_B_4_K_20_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}