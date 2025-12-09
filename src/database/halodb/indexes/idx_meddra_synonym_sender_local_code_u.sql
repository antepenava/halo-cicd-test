create index halodb.idx_meddra_synonym_sender_local_code_u on
    halodb.meddra_synonym ( upper(sender_local_code) );


-- sqlcl_snapshot {"hash":"896ba5a11a696d4bacac7a5e8ccd96b6a54ddacb","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_SENDER_LOCAL_CODE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_SENDER_LOCAL_CODE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SENDER_LOCAL_CODE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}