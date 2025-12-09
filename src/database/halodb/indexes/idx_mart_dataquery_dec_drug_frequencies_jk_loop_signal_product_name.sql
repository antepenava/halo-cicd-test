create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_loop_signal_product_name on
    halodb.mart_dataquery_dec_drug_frequencies_jk_loop (
        signal_product_name
    );


-- sqlcl_snapshot {"hash":"c24e63781fed38e1cc99d6d48171f668b14d6ce3","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_LOOP_SIGNAL_PRODUCT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_LOOP_SIGNAL_PRODUCT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_LOOP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SIGNAL_PRODUCT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}