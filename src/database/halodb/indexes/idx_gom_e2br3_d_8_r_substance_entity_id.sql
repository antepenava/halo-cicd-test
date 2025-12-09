create index halodb.idx_gom_e2br3_d_8_r_substance_entity_id on
    halodb.gom_e2br3_d_8_r_substance (
        entity_id
    );


-- sqlcl_snapshot {"hash":"cd76b9f46147d484984641afda907455b9474916","type":"INDEX","name":"IDX_GOM_E2BR3_D_8_R_SUBSTANCE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_8_R_SUBSTANCE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_8_R_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}