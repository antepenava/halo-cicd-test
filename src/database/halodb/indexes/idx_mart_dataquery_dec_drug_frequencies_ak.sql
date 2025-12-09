create index halodb.idx_mart_dataquery_dec_drug_frequencies_ak on
    halodb.mart_dataquery_dec_drug_frequencies (
        run_master_id,
        run_revision
    );


-- sqlcl_snapshot {"hash":"98337cc0b089e670a51a0faf5e8f4be8b191fd82","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_DRUG_FREQUENCIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RUN_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RUN_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}