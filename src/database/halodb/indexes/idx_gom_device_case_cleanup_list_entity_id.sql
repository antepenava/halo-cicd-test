create index halodb.idx_gom_device_case_cleanup_list_entity_id on
    halodb.gom_device_case_cleanup_list (
        entity_id
    );


-- sqlcl_snapshot {"hash":"463f027f85073c3ee4ef1b808b4d3cd7a95390d2","type":"INDEX","name":"IDX_GOM_DEVICE_CASE_CLEANUP_LIST_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEVICE_CASE_CLEANUP_LIST_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEVICE_CASE_CLEANUP_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}