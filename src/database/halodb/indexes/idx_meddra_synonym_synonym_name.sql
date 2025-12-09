create index halodb.idx_meddra_synonym_synonym_name on
    halodb.meddra_synonym (
        synonym_name
    );


-- sqlcl_snapshot {"hash":"8d7a1749289e49e7a773a1c668fe81bdd790abb3","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_SYNONYM_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_SYNONYM_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SYNONYM_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}