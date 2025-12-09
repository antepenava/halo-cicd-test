create index halodb.idx_gom_process_master_x_keywords_entity_id on
    halodb.gom_process_master_x_keywords (
        entity_id
    );


-- sqlcl_snapshot {"hash":"28e549792c20ecd07b474cdbd44e45c79918ba43","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_X_KEYWORDS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_X_KEYWORDS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_KEYWORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}