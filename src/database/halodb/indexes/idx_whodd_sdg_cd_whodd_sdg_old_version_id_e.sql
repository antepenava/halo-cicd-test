create index halodb.idx_whodd_sdg_cd_whodd_sdg_old_version_id_e on
    halodb.whodd_sdg_cd (
        whodd_sdg_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"a97a956b3b55398f263dfbbf865c233b818d44c6","type":"INDEX","name":"IDX_WHODD_SDG_CD_WHODD_SDG_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_CD_WHODD_SDG_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}