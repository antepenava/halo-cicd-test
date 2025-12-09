create index halodb.idx_import_qmsdocs_temp_audit_entity_id on
    halodb.import_qmsdocs_temp_audit (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e53283d88eadc7bb6efc7c4ae4237645787a6446","type":"INDEX","name":"IDX_IMPORT_QMSDOCS_TEMP_AUDIT_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMPORT_QMSDOCS_TEMP_AUDIT_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMPORT_QMSDOCS_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}