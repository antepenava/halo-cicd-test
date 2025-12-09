create index halodb.idx_mart_dataquery_dec_drug_frequencies_jk_select_pt on
    halodb.mart_dataquery_dec_drug_frequencies_jk_select (
        event_pt
    );


-- sqlcl_snapshot {"hash":"fed45dd6c7b218427e9ebb925f3f9a4cb8f704d1","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT_PT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT_PT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_DRUG_FREQUENCIES_JK_SELECT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>EVENT_PT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}