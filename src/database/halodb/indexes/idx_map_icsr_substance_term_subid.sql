create index halodb.idx_map_icsr_substance_term_subid on
    halodb.map_icsr_substance_term (
        reported_subid
    );


-- sqlcl_snapshot {"hash":"0b8a7886d526199b0a40d40e667e25ef12350515","type":"INDEX","name":"IDX_MAP_ICSR_SUBSTANCE_TERM_SUBID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_ICSR_SUBSTANCE_TERM_SUBID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_ICSR_SUBSTANCE_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REPORTED_SUBID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}