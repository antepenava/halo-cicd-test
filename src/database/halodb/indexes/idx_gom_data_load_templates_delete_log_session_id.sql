create index halodb.idx_gom_data_load_templates_delete_log_session_id on
    halodb.gom_data_load_templates_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"7c47b18f1fa33b3a8abb10fa7e9fe624412f822b","type":"INDEX","name":"IDX_GOM_DATA_LOAD_TEMPLATES_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DATA_LOAD_TEMPLATES_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DATA_LOAD_TEMPLATES_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}