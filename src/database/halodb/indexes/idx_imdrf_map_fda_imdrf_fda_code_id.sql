create index halodb.idx_imdrf_map_fda_imdrf_fda_code_id on
    halodb.imdrf_map_fda (
        imdrf_code,
        fda_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"f0da6ee25f2b75deb2ef7774e76fcb157b8fa462","type":"INDEX","name":"IDX_IMDRF_MAP_FDA_IMDRF_FDA_CODE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_FDA_IMDRF_FDA_CODE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_FDA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>IMDRF_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>FDA_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}