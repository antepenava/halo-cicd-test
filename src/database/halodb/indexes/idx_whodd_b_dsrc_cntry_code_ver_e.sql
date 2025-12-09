create index halodb.idx_whodd_b_dsrc_cntry_code_ver_e on
    halodb.whodd_b_dsource (
        country_code,
        whodd_b_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"32ee94ad85b7adbdc2ea40cb7ddfefebcf069b0d","type":"INDEX","name":"IDX_WHODD_B_DSRC_CNTRY_CODE_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_DSRC_CNTRY_CODE_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_DSOURCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COUNTRY_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}