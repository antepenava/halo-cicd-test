create unique index halodb.idx_whodd_c_thg_grp_id_mpid_atc_code_off_atc_ver_e on
    halodb.whodd_c_thg_grp (
        thg_grp_id,
        med_prod_id,
        atc_code,
        off_atc_code,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"ec74a2e7f5b4740ba92fb0c586e2c5d6296e2511","type":"INDEX","name":"IDX_WHODD_C_THG_GRP_ID_MPID_ATC_CODE_OFF_ATC_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_THG_GRP_ID_MPID_ATC_CODE_OFF_ATC_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_THG_GRP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>THG_GRP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MED_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>OFF_ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}