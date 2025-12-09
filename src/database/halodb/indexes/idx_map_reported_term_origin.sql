create index halodb.idx_map_reported_term_origin on
    halodb.map_reported_term (
        origin
    );


-- sqlcl_snapshot {"hash":"dd5f8e6f57d07a78848fe2251a4391ff7a4a3585","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_ORIGIN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_ORIGIN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORIGIN</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}