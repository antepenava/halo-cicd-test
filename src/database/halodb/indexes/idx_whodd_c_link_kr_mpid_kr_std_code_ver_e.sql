create index halodb.idx_whodd_c_link_kr_mpid_kr_std_code_ver_e on
    halodb.whodd_c_link_korea_mpid (
        kr_std_prod_code,
        whodd_c_link_korea_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"7d7fd9de1bf2eee832aca45ed59512070e6912a5","type":"INDEX","name":"IDX_WHODD_C_LINK_KR_MPID_KR_STD_CODE_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KR_MPID_KR_STD_CODE_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>KR_STD_PROD_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_LINK_KOREA_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}