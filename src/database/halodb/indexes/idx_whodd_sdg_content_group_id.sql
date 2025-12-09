create index halodb.idx_whodd_sdg_content_group_id on
    halodb.whodd_sdg_content (
        group_id
    );


-- sqlcl_snapshot {"hash":"1c8b8772e250379f60b8c0ed5f79bd7c69c0703b","type":"INDEX","name":"IDX_WHODD_SDG_CONTENT_GROUP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_CONTENT_GROUP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GROUP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}