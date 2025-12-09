create unique index halodb.gom_process_master_x_territory_con on
    halodb.gom_process_master_x_territory (
        gxt_master_id,
        gxt_territory_id,
        gxt_revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"b5821cf82c091550e846a1e6d3cacd45fe98d0f3","type":"INDEX","name":"GOM_PROCESS_MASTER_X_TERRITORY_CON","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_X_TERRITORY_CON</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_TERRITORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GXT_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GXT_TERRITORY_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GXT_REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}