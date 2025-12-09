create index halodb.idx_gom_lit_search_results_entity_id on
    halodb.gom_lit_search_results (
        entity_id
    );


-- sqlcl_snapshot {"hash":"fc9add71eb22985d7b8618c3901bd6ae7a213078","type":"INDEX","name":"IDX_GOM_LIT_SEARCH_RESULTS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_LIT_SEARCH_RESULTS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_LIT_SEARCH_RESULTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}