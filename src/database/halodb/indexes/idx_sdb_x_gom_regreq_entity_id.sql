create index halodb.idx_sdb_x_gom_regreq_entity_id on
    halodb.sdb_x_gom_regreq (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e5431d58e8ac3151abe17838415b3ab3fc54b233","type":"INDEX","name":"IDX_SDB_X_GOM_REGREQ_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_SDB_X_GOM_REGREQ_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>SDB_X_GOM_REGREQ</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}