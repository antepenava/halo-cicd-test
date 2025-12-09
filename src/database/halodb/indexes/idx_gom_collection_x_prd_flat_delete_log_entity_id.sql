create index halodb.idx_gom_collection_x_prd_flat_delete_log_entity_id on
    halodb.gom_collection_x_prd_flat_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"34c67b7df69b85291f97e515163032cad3cea5ac","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}