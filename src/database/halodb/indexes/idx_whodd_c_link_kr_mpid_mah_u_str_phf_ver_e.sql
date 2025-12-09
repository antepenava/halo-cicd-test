create index halodb.idx_whodd_c_link_kr_mpid_mah_u_str_phf_ver_e on
    halodb.whodd_c_link_korea_mpid ( upper(marketing_auth_holder),
        strength_text,
        pharm_form,
        whodd_c_link_korea_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"3d29e87438c56d0605bfbd1ebf80a2f091064108","type":"INDEX","name":"IDX_WHODD_C_LINK_KR_MPID_MAH_U_STR_PHF_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KR_MPID_MAH_U_STR_PHF_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"MARKETING_AUTH_HOLDER\")</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>STRENGTH_TEXT</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PHARM_FORM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_LINK_KOREA_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}