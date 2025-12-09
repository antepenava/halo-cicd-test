create unique index halodb.idx_map_who_unit on
    halodb.map_who_unit (
        who_unit_id,
        gom_lv_numval1
    );


-- sqlcl_snapshot {"hash":"b89ae38731fe8f026c1b7c4b45373d717afc4bd0","type":"INDEX","name":"IDX_MAP_WHO_UNIT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_WHO_UNIT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_WHO_UNIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHO_UNIT_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GOM_LV_NUMVAL1</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}