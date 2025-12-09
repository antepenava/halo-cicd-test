create index halodb.idx_whodd_sdg_content_cd_whodd_sdg_old_version_id_e on
    halodb.whodd_sdg_content_cd (
        whodd_sdg_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"736b4c5adc6c7cc392f1867d36e983ea5b22ad4d","type":"INDEX","name":"IDX_WHODD_SDG_CONTENT_CD_WHODD_SDG_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_CONTENT_CD_WHODD_SDG_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_CONTENT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}