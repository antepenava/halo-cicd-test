create index halodb.idx_npcg_load_entity_id on
    halodb.npcg_load (
        entity_id
    );


-- sqlcl_snapshot {"hash":"dcb2664959e77b4bf9c5cf65200bb6772a635939","type":"INDEX","name":"IDX_NPCG_LOAD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_NPCG_LOAD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>NPCG_LOAD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}