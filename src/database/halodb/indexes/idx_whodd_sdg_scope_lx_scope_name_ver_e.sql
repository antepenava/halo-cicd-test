create index halodb.idx_whodd_sdg_scope_lx_scope_name_ver_e on
    halodb.whodd_sdg_scope_lx (
        scope_name,
        whodd_sdg_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"301af9cc0c89b47610cacb5c730999c2bea9658d","type":"INDEX","name":"IDX_WHODD_SDG_SCOPE_LX_SCOPE_NAME_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_SCOPE_LX_SCOPE_NAME_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_SCOPE_LX</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCOPE_NAME</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}