create index halodb.idx_gom_adr_comm_import_log_entity_id on
    halodb.gom_adr_comm_import_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"0055ae4e12885a9396f1e7b76e74c02b3f41baa8","type":"INDEX","name":"IDX_GOM_ADR_COMM_IMPORT_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ADR_COMM_IMPORT_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ADR_COMM_IMPORT_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}