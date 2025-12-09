create index halodb.idx_whodd_b_substances_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_substances_cd (
        whodd_b_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"ebb93b9475d4210829b66d40cd72d236f66b54ef","type":"INDEX","name":"IDX_WHODD_B_SUBSTANCES_CD_WHODD_B_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_SUBSTANCES_CD_WHODD_B_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_SUBSTANCES_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}