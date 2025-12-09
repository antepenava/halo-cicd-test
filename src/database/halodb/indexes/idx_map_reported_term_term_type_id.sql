create index halodb.idx_map_reported_term_term_type_id on
    halodb.map_reported_term (
        term_type_id
    );


-- sqlcl_snapshot {"hash":"612cc6ddde1dae8d85045a92b55a70b77121db91","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_TERM_TYPE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_TERM_TYPE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}