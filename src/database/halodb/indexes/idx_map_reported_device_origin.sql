create index halodb.idx_map_reported_device_origin on
    halodb.map_reported_device (
        origin
    );


-- sqlcl_snapshot {"hash":"841206297f564689e704da3b1892442ab9c0c8a8","type":"INDEX","name":"IDX_MAP_REPORTED_DEVICE_ORIGIN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_DEVICE_ORIGIN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORIGIN</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}