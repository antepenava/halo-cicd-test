create index halodb.idx_gom_e2br3_argus_icsr_transfer_log_table_entity_id on
    halodb.gom_e2br3_argus_icsr_transfer_log_table (
        entity_id
    );


-- sqlcl_snapshot {"hash":"ceed3169b4867b1324c5a8bdce20595ab9f44a17","type":"INDEX","name":"IDX_GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG_TABLE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG_TABLE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_ARGUS_ICSR_TRANSFER_LOG_TABLE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}