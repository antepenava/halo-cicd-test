create index halodb.idx_gom_fu_intake_staging_coll on
    halodb.gom_fu_intake_staging (
        collection_id
    );


-- sqlcl_snapshot {"hash":"393e5975702a689d19b1edb21bea597d41034345","type":"INDEX","name":"IDX_GOM_FU_INTAKE_STAGING_COLL","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_FU_INTAKE_STAGING_COLL</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_FU_INTAKE_STAGING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}