create index halodb.idx_whodd_crt_jp_version_lmd_e on
    halodb.whodd_crt_jp_version (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"01b90fc59782ae3ccea5b4a5939154883c1a7d40","type":"INDEX","name":"IDX_WHODD_CRT_JP_VERSION_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_VERSION_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_VERSION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}