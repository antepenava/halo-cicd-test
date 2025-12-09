create index halodb.idx_whodd_c_link_korea_mpid_cd_whodd_c_link_korea_new_version_id_e on
    halodb.whodd_c_link_korea_mpid_cd (
        whodd_c_link_korea_new_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"92847399b1329020b2cbdfcc8a4357e300246491","type":"INDEX","name":"IDX_WHODD_C_LINK_KOREA_MPID_CD_WHODD_C_LINK_KOREA_NEW_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KOREA_MPID_CD_WHODD_C_LINK_KOREA_NEW_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_MPID_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_LINK_KOREA_NEW_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}