create unique index halodb.idx_whodd_c_pharma_prd_ppid_mpid_ver_e on
    halodb.whodd_c_pharma_prod (
        pharma_prod_id,
        med_prod_id,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"50c5b5125a1bd693cff7edc6b56db80dcd4d63a2","type":"INDEX","name":"IDX_WHODD_C_PHARMA_PRD_PPID_MPID_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PHARMA_PRD_PPID_MPID_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARMA_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PHARMA_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MED_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}