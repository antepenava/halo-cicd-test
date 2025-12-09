create index halodb.idx_map_reported_term_reported_drug_name on
    halodb.map_reported_term (
        reported_drug_name
    );


-- sqlcl_snapshot {"hash":"d067f3ea5b981f47da5da8cc8dc19f57a20681e1","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_REPORTED_DRUG_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REPORTED_DRUG_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}