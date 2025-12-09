create index halodb.idx_map_icsr_substance_term_substance_name on
    halodb.map_icsr_substance_term (
        reported_substance_name
    );


-- sqlcl_snapshot {"hash":"f304b969c1f1aebd0e80737638a0daba8df66dd6","type":"INDEX","name":"IDX_MAP_ICSR_SUBSTANCE_TERM_SUBSTANCE_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_ICSR_SUBSTANCE_TERM_SUBSTANCE_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_ICSR_SUBSTANCE_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REPORTED_SUBSTANCE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}