create index halodb.idx_mart_org_performance_entity_id on
    halodb.mart_org_performance (
        entity_id
    );


-- sqlcl_snapshot {"hash":"74fe5cff9799aa96fe70a14ad90ecd565439b801","type":"INDEX","name":"IDX_MART_ORG_PERFORMANCE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_ORG_PERFORMANCE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_ORG_PERFORMANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}