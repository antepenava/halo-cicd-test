create index halodb.idx_gom_e2br3_d_9_2_r_delete_log_entity_id on
    halodb.gom_e2br3_d_9_2_r_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e65c3d988ce158376e0fdb8a02a94df441f535dc","type":"INDEX","name":"IDX_GOM_E2BR3_D_9_2_R_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_9_2_R_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_9_2_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}