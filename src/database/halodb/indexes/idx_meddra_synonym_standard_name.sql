create index halodb.idx_meddra_synonym_standard_name on
    halodb.meddra_synonym (
        standard_name
    );


-- sqlcl_snapshot {"hash":"8eb37625e245aed66d67155f61fd0d35a2de74cc","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_STANDARD_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_STANDARD_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STANDARD_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}