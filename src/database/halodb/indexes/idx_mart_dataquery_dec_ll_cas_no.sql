create index halodb.idx_mart_dataquery_dec_ll_cas_no on
    halodb.mart_dataquery_dec_ll (
        case_number
    );


-- sqlcl_snapshot {"hash":"9519d2f79836e285c22624cc784ddba6b5d1a8a9","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_LL_CAS_NO","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_LL_CAS_NO</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_LL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CASE_NUMBER</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}