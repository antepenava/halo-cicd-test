create index halodb.idx_mir_device_info_distrib_delete_log_deleted_by on
    halodb.mir_device_info_distrib_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"de866e998c29397d3ce8b0f9bf20bb0369b834c0","type":"INDEX","name":"IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_INFO_DISTRIB_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}