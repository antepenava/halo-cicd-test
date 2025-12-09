create index halodb.idx_whodd_b_link_korea_mpid_cd_whodd_b_link_korea_new_version_id_e on
    halodb.whodd_b_link_korea_mpid_cd (
        whodd_b_link_korea_new_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"3e3b502ccef70a0cb164b8ebc50a7944d8677d6d","type":"INDEX","name":"IDX_WHODD_B_LINK_KOREA_MPID_CD_WHODD_B_LINK_KOREA_NEW_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KOREA_MPID_CD_WHODD_B_LINK_KOREA_NEW_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_MPID_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_LINK_KOREA_NEW_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}