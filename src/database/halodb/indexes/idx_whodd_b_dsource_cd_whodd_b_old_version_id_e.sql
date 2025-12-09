create index halodb.idx_whodd_b_dsource_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_dsource_cd (
        whodd_b_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"e86391ece0212915407ca1828424417a13b63410","type":"INDEX","name":"IDX_WHODD_B_DSOURCE_CD_WHODD_B_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_DSOURCE_CD_WHODD_B_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_DSOURCE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}