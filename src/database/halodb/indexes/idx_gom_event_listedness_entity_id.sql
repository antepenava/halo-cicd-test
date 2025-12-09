create index halodb.idx_gom_event_listedness_entity_id on
    halodb.gom_event_listedness (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e9fa9a3c447fe67889a3617c6c94db8ce181cdf0","type":"INDEX","name":"IDX_GOM_EVENT_LISTEDNESS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_LISTEDNESS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_LISTEDNESS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}