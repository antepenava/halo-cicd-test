create index halodb.idx_gom_duplicate_search_results_entity_id on
    halodb.gom_duplicate_search_results (
        entity_id
    );


-- sqlcl_snapshot {"hash":"300869948347063bf44ee52e8f03f7bb93b6b61c","type":"INDEX","name":"IDX_GOM_DUPLICATE_SEARCH_RESULTS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DUPLICATE_SEARCH_RESULTS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DUPLICATE_SEARCH_RESULTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}