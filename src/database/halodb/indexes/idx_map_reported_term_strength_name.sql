create index halodb.idx_map_reported_term_strength_name on
    halodb.map_reported_term (
        strength_name
    );


-- sqlcl_snapshot {"hash":"194ff8c1999fe22b1fc4ed68ab7acf987f5ce97b","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_STRENGTH_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_STRENGTH_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STRENGTH_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}