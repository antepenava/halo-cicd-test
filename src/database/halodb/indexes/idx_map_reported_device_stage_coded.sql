create index halodb.idx_map_reported_device_stage_coded on
    halodb.map_reported_device (
        stage_coded
    );


-- sqlcl_snapshot {"hash":"ecada894d2e33455f971de2ca2c3786def025164","type":"INDEX","name":"IDX_MAP_REPORTED_DEVICE_STAGE_CODED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_DEVICE_STAGE_CODED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STAGE_CODED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}