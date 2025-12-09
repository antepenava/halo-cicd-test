create index halodb.idx_mir_similar_incidents_period_entity_id on
    halodb.mir_similar_incidents_period (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e9aa4a8c141c0e875cedf051a938be2464797945","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_PERIOD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_PERIOD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS_PERIOD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}