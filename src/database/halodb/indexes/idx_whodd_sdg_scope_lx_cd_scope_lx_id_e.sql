create index halodb.idx_whodd_sdg_scope_lx_cd_scope_lx_id_e on
    halodb.whodd_sdg_scope_lx_cd (
        scope_lx_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"fc0521fe66c3a42e7217c4ef6069f1a7d6c7bcb6","type":"INDEX","name":"IDX_WHODD_SDG_SCOPE_LX_CD_SCOPE_LX_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_SCOPE_LX_CD_SCOPE_LX_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_SCOPE_LX_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCOPE_LX_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}