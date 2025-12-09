create index halodb.idx_mir_device_info_distrib_delete_log_entity_id on
    halodb.mir_device_info_distrib_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"bc685895b823230ec8487c791365280626f666d7","type":"INDEX","name":"IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_INFO_DISTRIB_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_INFO_DISTRIB_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}