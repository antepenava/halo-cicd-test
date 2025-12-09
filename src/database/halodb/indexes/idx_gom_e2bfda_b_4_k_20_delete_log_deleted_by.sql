create index halodb.idx_gom_e2bfda_b_4_k_20_delete_log_deleted_by on
    halodb.gom_e2bfda_b_4_k_20_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"c8fa219185825d0b879850e8117bdb0d31db3375","type":"INDEX","name":"IDX_GOM_E2BFDA_B_4_K_20_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BFDA_B_4_K_20_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BFDA_B_4_K_20_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}