create index halodb.idx_gom_fu_intake_staging_entity_id on
    halodb.gom_fu_intake_staging (
        entity_id
    );


-- sqlcl_snapshot {"hash":"47065ed16ed584333a11536a580b013d42298653","type":"INDEX","name":"IDX_GOM_FU_INTAKE_STAGING_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_FU_INTAKE_STAGING_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_FU_INTAKE_STAGING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}