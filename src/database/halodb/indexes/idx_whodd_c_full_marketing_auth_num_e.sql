create index halodb.idx_whodd_c_full_marketing_auth_num_e on
    halodb.whodd_c_full (
        marketing_auth_num,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1f79279705ea11baab7ef9bb7ea0746d573e6d68","type":"INDEX","name":"IDX_WHODD_C_FULL_MARKETING_AUTH_NUM_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_FULL_MARKETING_AUTH_NUM_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MARKETING_AUTH_NUM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}