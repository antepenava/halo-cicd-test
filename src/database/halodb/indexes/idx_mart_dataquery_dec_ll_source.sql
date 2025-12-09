create index halodb.idx_mart_dataquery_dec_ll_source on
    halodb.mart_dataquery_dec_ll (
        source
    );


-- sqlcl_snapshot {"hash":"03936825d575612c16efb3a81ae41ae190e09aec","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_LL_SOURCE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_LL_SOURCE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_LL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}