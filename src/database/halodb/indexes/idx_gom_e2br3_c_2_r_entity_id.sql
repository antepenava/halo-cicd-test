create index halodb.idx_gom_e2br3_c_2_r_entity_id on
    halodb.gom_e2br3_c_2_r (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1e6bd887073e8a97c0b318f88e520e5cdeeddbea","type":"INDEX","name":"IDX_GOM_E2BR3_C_2_R_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_C_2_R_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_C_2_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}