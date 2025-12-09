create index halodb.idx_gom_event_listedness_mr on
    halodb.gom_event_listedness (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"e9f6e75ced74c5d9c955cba048fc80f69c546615","type":"INDEX","name":"IDX_GOM_EVENT_LISTEDNESS_MR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_LISTEDNESS_MR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_LISTEDNESS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}