create unique index halodb.idx_whodd_sdg_scope_lx_id_ver_e on
    halodb.whodd_sdg_scope_lx (
        scope_lx_id,
        whodd_sdg_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"d26b75d0a0216efaafe6f6f00e82008e5462417a","type":"INDEX","name":"IDX_WHODD_SDG_SCOPE_LX_ID_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_SCOPE_LX_ID_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_SCOPE_LX</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCOPE_LX_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}