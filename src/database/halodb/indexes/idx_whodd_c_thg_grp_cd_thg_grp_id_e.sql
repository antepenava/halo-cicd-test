create index halodb.idx_whodd_c_thg_grp_cd_thg_grp_id_e on
    halodb.whodd_c_thg_grp_cd (
        thg_grp_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"58214566bd5788596b2d8817c139252ea4c47343","type":"INDEX","name":"IDX_WHODD_C_THG_GRP_CD_THG_GRP_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_THG_GRP_CD_THG_GRP_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_THG_GRP_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>THG_GRP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}