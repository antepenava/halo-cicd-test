create unique index halodb.idx_whodd_b_link_korea_version_shtver_lang_e on
    halodb.whodd_b_link_korea_version (
        short_version,
        entity_id
    );


-- sqlcl_snapshot {"hash":"ac531a7ebcf959f4be6b67b849446ef5eacb795e","type":"INDEX","name":"IDX_WHODD_B_LINK_KOREA_VERSION_SHTVER_LANG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KOREA_VERSION_SHTVER_LANG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_VERSION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SHORT_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}