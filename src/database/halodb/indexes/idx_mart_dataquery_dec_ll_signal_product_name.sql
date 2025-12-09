create index halodb.idx_mart_dataquery_dec_ll_signal_product_name on
    halodb.mart_dataquery_dec_ll (
        signal_product_name
    );


-- sqlcl_snapshot {"hash":"fe6bbc0edb699850ed512a4727b661e48bb59481","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_LL_SIGNAL_PRODUCT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_LL_SIGNAL_PRODUCT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_LL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SIGNAL_PRODUCT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}