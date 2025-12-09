create index halodb.idx_mir_mfr_investigation_delete_log_entity_id on
    halodb.mir_mfr_investigation_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"7eb5f4eb068c73d8b109bcc3710d65afe44d329c","type":"INDEX","name":"IDX_MIR_MFR_INVESTIGATION_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_INVESTIGATION_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_INVESTIGATION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}