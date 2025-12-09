create index halodb.idx_gom_event_listedness_de on
    halodb.gom_event_listedness (
        product_id,
        event_id
    );


-- sqlcl_snapshot {"hash":"24e02f92d2a15feaa22d358d8112baa700598057","type":"INDEX","name":"IDX_GOM_EVENT_LISTEDNESS_DE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_LISTEDNESS_DE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_LISTEDNESS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>EVENT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}