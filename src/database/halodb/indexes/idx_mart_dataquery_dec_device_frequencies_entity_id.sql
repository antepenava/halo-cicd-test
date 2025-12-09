create index halodb.idx_mart_dataquery_dec_device_frequencies_entity_id on
    halodb.mart_dataquery_dec_device_frequencies (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f38a857d018ba8ed41a6713557489978ba15f153","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_DEVICE_FREQUENCIES_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_DEVICE_FREQUENCIES_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_DEVICE_FREQUENCIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}