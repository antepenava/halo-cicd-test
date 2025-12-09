create index halodb.idx_gom_process_master_x_territory_entity_id on
    halodb.gom_process_master_x_territory (
        entity_id
    );


-- sqlcl_snapshot {"hash":"706e6b77ac5178d900f07c7aed92ba75724132b4","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_X_TERRITORY_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_X_TERRITORY_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_TERRITORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}