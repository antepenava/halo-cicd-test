create index halodb.idx_idap_files_to_include_always_entity_id on
    halodb.idap_files_to_include_always (
        entity_id
    );


-- sqlcl_snapshot {"hash":"eb32a2aa0270584d64b203eeddb428709ebec77e","type":"INDEX","name":"IDX_IDAP_FILES_TO_INCLUDE_ALWAYS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDAP_FILES_TO_INCLUDE_ALWAYS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDAP_FILES_TO_INCLUDE_ALWAYS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}