create index halodb.idx_psr_approval_delete_log_session_id on
    halodb.psr_approval_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"ea0b7d79d75b6e6b17ff7b91cf7e7033e54f20b1","type":"INDEX","name":"IDX_PSR_APPROVAL_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_PSR_APPROVAL_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>PSR_APPROVAL_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}