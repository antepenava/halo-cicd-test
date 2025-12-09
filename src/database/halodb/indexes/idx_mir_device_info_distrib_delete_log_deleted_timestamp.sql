create index halodb.idx_mir_device_info_distrib_delete_log_deleted_timestamp on
    halodb.mir_device_info_distrib_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"3a0a1eb0512fa2130b4d169d076332baee5fd5e6","type":"INDEX","name":"IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_INFO_DISTRIB_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}