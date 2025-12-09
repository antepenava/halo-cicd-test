create unique index halodb.idx_whodd_b_link_korea_version_vernum_lang_e on
    halodb.whodd_b_link_korea_version (
        version_date_number,
        entity_id
    );


-- sqlcl_snapshot {"hash":"120f8d93155e51c7cdd9acdbf8e06d331e2c5e14","type":"INDEX","name":"IDX_WHODD_B_LINK_KOREA_VERSION_VERNUM_LANG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KOREA_VERSION_VERNUM_LANG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_VERSION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>VERSION_DATE_NUMBER</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}