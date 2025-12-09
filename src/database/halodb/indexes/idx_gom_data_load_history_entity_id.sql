create index halodb.idx_gom_data_load_history_entity_id on
    halodb.gom_data_load_history (
        entity_id
    );


-- sqlcl_snapshot {"hash":"04afa4f8bf081d7e708b52c6525cf172dae2e5ad","type":"INDEX","name":"IDX_GOM_DATA_LOAD_HISTORY_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DATA_LOAD_HISTORY_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DATA_LOAD_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}