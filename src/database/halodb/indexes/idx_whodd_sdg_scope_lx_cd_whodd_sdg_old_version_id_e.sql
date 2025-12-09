create index halodb.idx_whodd_sdg_scope_lx_cd_whodd_sdg_old_version_id_e on
    halodb.whodd_sdg_scope_lx_cd (
        whodd_sdg_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"f9bcb0af099c3e399f4ad0b9b53823f7d1e8f556","type":"INDEX","name":"IDX_WHODD_SDG_SCOPE_LX_CD_WHODD_SDG_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_SCOPE_LX_CD_WHODD_SDG_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_SCOPE_LX_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}