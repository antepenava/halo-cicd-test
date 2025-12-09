create index halodb.idx_gom_e2br3_c_4_r_delete_log_entity_id on
    halodb.gom_e2br3_c_4_r_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"481cad146d54e85a3f70713fb40e4f9dd909e535","type":"INDEX","name":"IDX_GOM_E2BR3_C_4_R_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_C_4_R_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_C_4_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}