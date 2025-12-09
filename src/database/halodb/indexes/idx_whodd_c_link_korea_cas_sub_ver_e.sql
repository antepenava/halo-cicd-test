create index halodb.idx_whodd_c_link_korea_cas_sub_ver_e on
    halodb.whodd_c_link_korea_cas (
        kr_substance_code,
        whodd_c_link_korea_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"511d0506cfb394ad48656d32d412d8103642e206","type":"INDEX","name":"IDX_WHODD_C_LINK_KOREA_CAS_SUB_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KOREA_CAS_SUB_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_CAS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>KR_SUBSTANCE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_LINK_KOREA_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}