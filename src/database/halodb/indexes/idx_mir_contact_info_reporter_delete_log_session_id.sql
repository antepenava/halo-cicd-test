create index halodb.idx_mir_contact_info_reporter_delete_log_session_id on
    halodb.mir_contact_info_reporter_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"800a5b90b9e845c7d28b09791946c2b9227c1388","type":"INDEX","name":"IDX_MIR_CONTACT_INFO_REPORTER_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CONTACT_INFO_REPORTER_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CONTACT_INFO_REPORTER_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}