create index halodb.idx_mir_dev_ukab_cert_num_delete_log_entity_id on
    halodb.mir_dev_ukab_cert_num_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"5f07bdc4ee26c8b2b61a7aac21b371205de86810","type":"INDEX","name":"IDX_MIR_DEV_UKAB_CERT_NUM_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_UKAB_CERT_NUM_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_UKAB_CERT_NUM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}