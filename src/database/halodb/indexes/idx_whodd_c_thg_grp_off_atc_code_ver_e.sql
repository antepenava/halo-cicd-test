create index halodb.idx_whodd_c_thg_grp_off_atc_code_ver_e on
    halodb.whodd_c_thg_grp (
        off_atc_code,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"270cf84feb8ea67c265c039831770d8808d08c1a","type":"INDEX","name":"IDX_WHODD_C_THG_GRP_OFF_ATC_CODE_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_THG_GRP_OFF_ATC_CODE_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_THG_GRP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OFF_ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}