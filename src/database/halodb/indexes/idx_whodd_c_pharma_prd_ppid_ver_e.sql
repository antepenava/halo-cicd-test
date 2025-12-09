create unique index halodb.idx_whodd_c_pharma_prd_ppid_ver_e on
    halodb.whodd_c_pharma_prod (
        pharma_prod_id,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"84114de4ad69c933455ea543bc4cd3066f7e8099","type":"INDEX","name":"IDX_WHODD_C_PHARMA_PRD_PPID_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PHARMA_PRD_PPID_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARMA_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PHARMA_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}