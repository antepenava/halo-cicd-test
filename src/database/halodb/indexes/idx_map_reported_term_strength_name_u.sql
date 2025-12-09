create index halodb.idx_map_reported_term_strength_name_u on
    halodb.map_reported_term ( upper(strength_name) );


-- sqlcl_snapshot {"hash":"c5de0add837727304b7c6fd451dc0973570cc5e1","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_STRENGTH_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_STRENGTH_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"STRENGTH_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}