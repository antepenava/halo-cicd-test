create index halodb.idx_imdrf_map_fda_ncit_code_id on
    halodb.imdrf_map_fda (
        ncit_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"e30021356a6d575797781f70c448cd1316718798","type":"INDEX","name":"IDX_IMDRF_MAP_FDA_NCIT_CODE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_FDA_NCIT_CODE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_FDA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NCIT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}