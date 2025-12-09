create index halodb.idx_whodd_sdg_content_cd_group_id_e on
    halodb.whodd_sdg_content_cd (
        group_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"096f042de4551880fb92d994ce11823a503a6de0","type":"INDEX","name":"IDX_WHODD_SDG_CONTENT_CD_GROUP_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_CONTENT_CD_GROUP_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_CONTENT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GROUP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}