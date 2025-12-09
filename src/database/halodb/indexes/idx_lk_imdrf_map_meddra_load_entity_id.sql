create index halodb.idx_lk_imdrf_map_meddra_load_entity_id on
    halodb.imdrf_map_meddra_load (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f489ec547085b55fb14839742e0991bdc3fd39fb","type":"INDEX","name":"IDX_LK_IMDRF_MAP_MEDDRA_LOAD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_LK_IMDRF_MAP_MEDDRA_LOAD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_MEDDRA_LOAD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}