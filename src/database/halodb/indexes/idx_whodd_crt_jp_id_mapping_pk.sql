create unique index halodb.idx_whodd_crt_jp_id_mapping_pk on
    halodb.whodd_crt_jp_id_mapping (
        whodd_crt_jp_id_mapping_id
    );


-- sqlcl_snapshot {"hash":"1cb1a94f1648e3d9151290715512ec0c0d482d7e","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_CRT_JP_ID_MAPPING_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}