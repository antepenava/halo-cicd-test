create index halodb.idx_gom_e2br3_icsr_json_import_log_entity_id on
    halodb.gom_e2br3_icsr_json_import_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"cf3123bf2eed22176876e5365bfdfb13f1d15e98","type":"INDEX","name":"IDX_GOM_E2BR3_ICSR_JSON_IMPORT_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_ICSR_JSON_IMPORT_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_ICSR_JSON_IMPORT_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}