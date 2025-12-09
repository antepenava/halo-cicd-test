create unique index halodb.ak_mir_initial_reporter_info on
    halodb.mir_initial_reporter_info (
        master_id,
        revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"24a9bca83ab9ab41c62a7c2b8e2a5500c38c22d1","type":"INDEX","name":"AK_MIR_INITIAL_REPORTER_INFO","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>AK_MIR_INITIAL_REPORTER_INFO</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INITIAL_REPORTER_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}