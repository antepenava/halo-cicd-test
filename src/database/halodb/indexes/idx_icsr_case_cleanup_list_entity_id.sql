create index halodb.idx_icsr_case_cleanup_list_entity_id on
    halodb.icsr_case_cleanup_list (
        entity_id
    );


-- sqlcl_snapshot {"hash":"c4d83b1ef2b57bd38afef83a97a38c204fbf1ffe","type":"INDEX","name":"IDX_ICSR_CASE_CLEANUP_LIST_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ICSR_CASE_CLEANUP_LIST_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ICSR_CASE_CLEANUP_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}