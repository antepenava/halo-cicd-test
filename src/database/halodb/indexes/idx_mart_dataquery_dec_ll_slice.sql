create index halodb.idx_mart_dataquery_dec_ll_slice on
    halodb.mart_dataquery_dec_ll (
        data_slice_seq_no
    );


-- sqlcl_snapshot {"hash":"0de2d2f36445d329f2274711ddcac6f8652f6bc1","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_LL_SLICE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_LL_SLICE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_LL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DATA_SLICE_SEQ_NO</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}