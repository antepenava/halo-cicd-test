create index halodb.idx_map_icsr_substance_term_modified_date on
    halodb.map_icsr_substance_term (
        modified_date
    );


-- sqlcl_snapshot {"hash":"71bdf8aa1f5928be0c952b0094302b7491c1e4ff","type":"INDEX","name":"IDX_MAP_ICSR_SUBSTANCE_TERM_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_ICSR_SUBSTANCE_TERM_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_ICSR_SUBSTANCE_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}