create index halodb.idx_mart_signal_productlist_entity_id on
    halodb.mart_signal_productlist (
        entity_id
    );


-- sqlcl_snapshot {"hash":"b51e955b296b7b964c7223224ab6f8487569763f","type":"INDEX","name":"IDX_MART_SIGNAL_PRODUCTLIST_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_SIGNAL_PRODUCTLIST_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_SIGNAL_PRODUCTLIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}