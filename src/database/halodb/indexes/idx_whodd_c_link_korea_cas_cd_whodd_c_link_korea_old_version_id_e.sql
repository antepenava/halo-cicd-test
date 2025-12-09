create index halodb.idx_whodd_c_link_korea_cas_cd_whodd_c_link_korea_old_version_id_e on
    halodb.whodd_c_link_korea_cas_cd (
        whodd_c_link_korea_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"2bb455df10a62e9db8d880554cfc564df5b0a626","type":"INDEX","name":"IDX_WHODD_C_LINK_KOREA_CAS_CD_WHODD_C_LINK_KOREA_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KOREA_CAS_CD_WHODD_C_LINK_KOREA_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_CAS_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_LINK_KOREA_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}