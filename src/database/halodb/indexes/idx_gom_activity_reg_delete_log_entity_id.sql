create index halodb.idx_gom_activity_reg_delete_log_entity_id on
    halodb.gom_activity_reg_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"cb2d48bdbf6381147808189d083eed59ec25740b","type":"INDEX","name":"IDX_GOM_ACTIVITY_REG_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ACTIVITY_REG_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ACTIVITY_REG_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}