create index halodb.idx_meddra_synonym_sender_local_code on
    halodb.meddra_synonym (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"297e16852315538eec94a143289d68869bd9a37d","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_SENDER_LOCAL_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_SENDER_LOCAL_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}