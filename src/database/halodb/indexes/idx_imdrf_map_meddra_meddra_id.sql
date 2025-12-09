create index halodb.idx_imdrf_map_meddra_meddra_id on
    halodb.imdrf_map_meddra (
        meddra_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"44d9b937a11d816cf17f2d9a9109907760228600","type":"INDEX","name":"IDX_IMDRF_MAP_MEDDRA_MEDDRA_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_MEDDRA_MEDDRA_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_MEDDRA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}