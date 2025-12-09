create index halodb.idx_gom_system_baseline_entity_id on
    halodb.gom_system_baseline (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1bb8e6d08d500a49fe003bf649d5dd2dea273966","type":"INDEX","name":"IDX_GOM_SYSTEM_BASELINE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_SYSTEM_BASELINE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_SYSTEM_BASELINE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}