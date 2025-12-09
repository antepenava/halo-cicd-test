create index halodb.idx_gom_orgentity_x_orgentity_delete_log_entity_id on
    halodb.gom_orgentity_x_orgentity_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"d37dfa3b44fb3dece3760cb3873a0c567bddba2c","type":"INDEX","name":"IDX_GOM_ORGENTITY_X_ORGENTITY_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITY_X_ORGENTITY_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_ORGENTITY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}