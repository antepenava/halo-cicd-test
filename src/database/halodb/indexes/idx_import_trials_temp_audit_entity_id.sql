create index halodb.idx_import_trials_temp_audit_entity_id on
    halodb.import_trials_temp_audit (
        entity_id
    );


-- sqlcl_snapshot {"hash":"ee70b7ad5c385a4d0e616d1a89acca0bddae12ee","type":"INDEX","name":"IDX_IMPORT_TRIALS_TEMP_AUDIT_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMPORT_TRIALS_TEMP_AUDIT_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMPORT_TRIALS_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}