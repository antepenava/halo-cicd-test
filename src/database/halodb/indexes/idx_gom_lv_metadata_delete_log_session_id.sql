create index halodb.idx_gom_lv_metadata_delete_log_session_id on
    halodb.gom_lv_metadata_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"3c7cb2a60dfa765e62c3ba2d2ffa978a8362f1e4","type":"INDEX","name":"IDX_GOM_LV_METADATA_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_LV_METADATA_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_LV_METADATA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}