create index halodb.idx_mir_device_class_ivdr_delete_log_entity_id on
    halodb.mir_device_class_ivdr_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"70067677c0842e3dcfcd781d82cfb954fdd3be5f","type":"INDEX","name":"IDX_MIR_DEVICE_CLASS_IVDR_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_CLASS_IVDR_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_CLASS_IVDR_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}