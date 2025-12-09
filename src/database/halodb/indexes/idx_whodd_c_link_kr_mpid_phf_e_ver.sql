create index halodb.idx_whodd_c_link_kr_mpid_phf_e_ver on
    halodb.whodd_c_link_korea_mpid (
        pharm_form,
        whodd_c_link_korea_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"cc2a5f17fc7779c852b3f9ff07cb69c120f86fa9","type":"INDEX","name":"IDX_WHODD_C_LINK_KR_MPID_PHF_E_VER","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KR_MPID_PHF_E_VER</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PHARM_FORM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_LINK_KOREA_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}