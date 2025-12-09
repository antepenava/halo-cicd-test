create index halodb.idx_mart_dataquery_dec_drug_frequencies_pt on
    halodb.mart_dataquery_dec_drug_frequencies (
        event_pt
    );


-- sqlcl_snapshot {"hash":"c66b508615ce9ad48d94c888dd7a4a6541bc946d","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_PT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_PT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_DRUG_FREQUENCIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>EVENT_PT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}