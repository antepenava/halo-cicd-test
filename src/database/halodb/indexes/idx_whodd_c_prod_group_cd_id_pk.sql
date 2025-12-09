create unique index halodb.idx_whodd_c_prod_group_cd_id_pk on
    halodb.whodd_c_prod_group_cd (
        whodd_c_prod_group_cd_id
    );


-- sqlcl_snapshot {"hash":"8d224f34962a1ea34e77a458ffb97a09ea0e2380","type":"INDEX","name":"IDX_WHODD_C_PROD_GROUP_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PROD_GROUP_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PROD_GROUP_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_PROD_GROUP_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}