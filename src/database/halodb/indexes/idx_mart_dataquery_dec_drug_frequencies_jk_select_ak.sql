create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_ak on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        run_master_id,
        run_revision
    );


-- sqlcl_snapshot {"hash":"eaf5f687a72d8e339ca3fda63f4f28da47ad62e7","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RUN_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RUN_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}