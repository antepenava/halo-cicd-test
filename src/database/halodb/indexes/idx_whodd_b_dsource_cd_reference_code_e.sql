create index halodb.idx_whodd_b_dsource_cd_reference_code_e on
    halodb.whodd_b_dsource_cd (
        reference_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c5f35a40de6fa13ed688f128bc7750bb3d138a5f","type":"INDEX","name":"IDX_WHODD_B_DSOURCE_CD_REFERENCE_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_DSOURCE_CD_REFERENCE_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_DSOURCE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REFERENCE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}