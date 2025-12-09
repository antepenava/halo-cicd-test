create unique index halodb.idx_whodd_b_link_kr_cas_cas_num_ver_e on
    halodb.whodd_b_link_korea_cas (
        cas_num,
        whodd_b_link_korea_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"5ef9bfa62fbb46ea0c5e4bd1dc7c1785de58f871","type":"INDEX","name":"IDX_WHODD_B_LINK_KR_CAS_CAS_NUM_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KR_CAS_CAS_NUM_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_CAS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CAS_NUM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_LINK_KOREA_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}