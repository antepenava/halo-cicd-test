create index halodb.idx_gom_icsr_case_cleanup_list_entity_id on
    halodb.gom_icsr_case_cleanup_list (
        entity_id
    );


-- sqlcl_snapshot {"hash":"47ab1e824965ac2e72909809e6c636b09967f547","type":"INDEX","name":"IDX_GOM_ICSR_CASE_CLEANUP_LIST_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ICSR_CASE_CLEANUP_LIST_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ICSR_CASE_CLEANUP_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}