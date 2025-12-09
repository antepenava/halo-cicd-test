create index halodb.idx_gom_process_master_x_product_delete_log_session_id on
    halodb.gom_process_master_x_product_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"1eebae742c5b0a20ede59b2f2082a7aa3df98ed9","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_X_PRODUCT_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_X_PRODUCT_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_PRODUCT_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}