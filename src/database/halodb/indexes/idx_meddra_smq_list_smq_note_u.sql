create index halodb.idx_meddra_smq_list_smq_note_u on
    halodb.meddra_smq_list ( upper(smq_note) );


-- sqlcl_snapshot {"hash":"08e2bec28373b5817019eeb34dd8918f8ed65093","type":"INDEX","name":"IDX_MEDDRA_SMQ_LIST_SMQ_NOTE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LIST_SMQ_NOTE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SMQ_NOTE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}