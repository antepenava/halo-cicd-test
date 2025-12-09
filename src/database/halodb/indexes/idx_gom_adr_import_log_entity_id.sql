create index halodb.idx_gom_adr_import_log_entity_id on
    halodb.gom_adr_import_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"a60afd1674fcd10fd26a3ca8f5f0a5c392e9bb65","type":"INDEX","name":"IDX_GOM_ADR_IMPORT_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ADR_IMPORT_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ADR_IMPORT_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}