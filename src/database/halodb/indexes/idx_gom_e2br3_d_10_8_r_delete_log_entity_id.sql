create index halodb.idx_gom_e2br3_d_10_8_r_delete_log_entity_id on
    halodb.gom_e2br3_d_10_8_r_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"abbf87ee2904fa24fa434bfd4d90c5549b2ce530","type":"INDEX","name":"IDX_GOM_E2BR3_D_10_8_R_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_10_8_R_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_8_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}