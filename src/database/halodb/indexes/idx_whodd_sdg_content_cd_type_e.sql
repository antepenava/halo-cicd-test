create index halodb.idx_whodd_sdg_content_cd_type_e on
    halodb.whodd_sdg_content_cd (
        cd_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"da7494f4e7d4113f2ff26e74860916b977f9b5e9","type":"INDEX","name":"IDX_WHODD_SDG_CONTENT_CD_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_CONTENT_CD_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_CONTENT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CD_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}