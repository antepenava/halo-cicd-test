create index halodb.idx_map_reported_term_scientific_code_u on
    halodb.map_reported_term ( upper(scientific_code) );


-- sqlcl_snapshot {"hash":"bee00d0ee95fa5853b5048155221ef4463842340","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_SCIENTIFIC_CODE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_SCIENTIFIC_CODE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SCIENTIFIC_CODE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}