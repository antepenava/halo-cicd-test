create index halodb.idx_imdrf_map_meddra_imdrf_meddra on
    halodb.imdrf_map_meddra (
        imdrf_code,
        meddra_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c876841f51bfb5324224e6e66edba6ab98a92091","type":"INDEX","name":"IDX_IMDRF_MAP_MEDDRA_IMDRF_MEDDRA","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_MEDDRA_IMDRF_MEDDRA</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_MEDDRA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>IMDRF_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}