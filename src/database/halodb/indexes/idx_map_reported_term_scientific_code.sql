create index halodb.idx_map_reported_term_scientific_code on
    halodb.map_reported_term (
        scientific_code
    );


-- sqlcl_snapshot {"hash":"aa0d4966f3c4187f9d75bc0178ea0cdcd292cecb","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_SCIENTIFIC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_SCIENTIFIC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCIENTIFIC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}