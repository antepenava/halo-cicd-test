create index halodb.idx_whodd_b_sub_sub_name_u_ver_e on
    halodb.whodd_b_substances ( upper(substance_name),
        whodd_b_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"117d504f6b2db1db1b95317601dab1c89fafe471","type":"INDEX","name":"IDX_WHODD_B_SUB_SUB_NAME_U_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_SUB_SUB_NAME_U_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_SUBSTANCES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SUBSTANCE_NAME\")</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}