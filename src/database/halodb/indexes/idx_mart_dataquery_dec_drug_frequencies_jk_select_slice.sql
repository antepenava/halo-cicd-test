create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_slice on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        data_slice_seq_no
    );


-- sqlcl_snapshot {"hash":"c513e9d8780839a7cf0433fb522c2a1166f7c538","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT_SLICE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT_SLICE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DATA_SLICE_SEQ_NO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}