create index halodb.idx_whodd_b_manufacturers_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_manufacturers_cd (
        whodd_b_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"09f3e8ec5baf9fea5ff3170e88758255fcd842c2","type":"INDEX","name":"IDX_WHODD_B_MANUFACTURERS_CD_WHODD_B_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_MANUFACTURERS_CD_WHODD_B_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_MANUFACTURERS_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}