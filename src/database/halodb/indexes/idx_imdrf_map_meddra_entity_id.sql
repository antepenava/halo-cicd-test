create index halodb.idx_imdrf_map_meddra_entity_id on
    halodb.imdrf_map_meddra (
        entity_id
    );


-- sqlcl_snapshot {"hash":"cc038f2b8bd8b95151d0395dc472ff49f12f1d09","type":"INDEX","name":"IDX_IMDRF_MAP_MEDDRA_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_MEDDRA_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_MEDDRA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}