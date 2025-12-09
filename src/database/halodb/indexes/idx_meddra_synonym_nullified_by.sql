create index halodb.idx_meddra_synonym_nullified_by on
    halodb.meddra_synonym (
        nullified_by
    );


-- sqlcl_snapshot {"hash":"0dbcaf396100c900d013daec90fc44d829b1b4cb","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_NULLIFIED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_NULLIFIED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NULLIFIED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}