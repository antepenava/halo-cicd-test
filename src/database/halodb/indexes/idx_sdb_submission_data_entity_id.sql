create index halodb.idx_sdb_submission_data_entity_id on
    halodb.sdb_submission_data (
        entity_id
    );


-- sqlcl_snapshot {"hash":"60adbacc7a0d2e537ccc760fe0c135f053f7def8","type":"INDEX","name":"IDX_SDB_SUBMISSION_DATA_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_SDB_SUBMISSION_DATA_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>SDB_SUBMISSION_DATA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}