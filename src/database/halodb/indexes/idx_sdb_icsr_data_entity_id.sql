create index halodb.idx_sdb_icsr_data_entity_id on
    halodb.sdb_icsr_data (
        entity_id
    );


-- sqlcl_snapshot {"hash":"186aff2cbf0bef0cb217223a87a0cb4ad2165f62","type":"INDEX","name":"IDX_SDB_ICSR_DATA_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_SDB_ICSR_DATA_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>SDB_ICSR_DATA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}