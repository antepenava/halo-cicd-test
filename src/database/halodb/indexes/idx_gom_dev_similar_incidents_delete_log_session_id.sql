create index halodb.idx_gom_dev_similar_incidents_delete_log_session_id on
    halodb.gom_dev_similar_incidents_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"0465d8fe2961be420eeb9eb03be74514b234bcc3","type":"INDEX","name":"IDX_GOM_DEV_SIMILAR_INCIDENTS_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_SIMILAR_INCIDENTS_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_SIMILAR_INCIDENTS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}