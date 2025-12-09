create index halodb.idx_mir_device_info_distrib_delete_log_session_id on
    halodb.mir_device_info_distrib_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"4ca4165c558b332d64a58af34a13b2fd6f9c0f02","type":"INDEX","name":"IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_INFO_DISTRIB_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}