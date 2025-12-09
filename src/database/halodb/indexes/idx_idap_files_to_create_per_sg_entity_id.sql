create index halodb.idx_idap_files_to_create_per_sg_entity_id on
    halodb.idap_files_to_create_per_sg (
        entity_id
    );


-- sqlcl_snapshot {"hash":"9806670c0b8db2cdc594d88919c0548c884a12a2","type":"INDEX","name":"IDX_IDAP_FILES_TO_CREATE_PER_SG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDAP_FILES_TO_CREATE_PER_SG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDAP_FILES_TO_CREATE_PER_SG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}