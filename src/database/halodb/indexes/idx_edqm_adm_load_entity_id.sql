create index halodb.idx_edqm_adm_load_entity_id on
    halodb.edqm_adm_load (
        entity_id
    );


-- sqlcl_snapshot {"hash":"203c7fd6ee298a6c46b46f5a488dd1b9b6874e83","type":"INDEX","name":"IDX_EDQM_ADM_LOAD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_EDQM_ADM_LOAD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>EDQM_ADM_LOAD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}