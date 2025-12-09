create index halodb.idx_mart_dataquery_case_series_entity_id on
    halodb.mart_dataquery_case_series (
        entity_id
    );


-- sqlcl_snapshot {"hash":"34857081a69e8d7d4b0aa3e6f2ca1e241215c430","type":"INDEX","name":"IDX_MART_DATAQUERY_CASE_SERIES_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_CASE_SERIES_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_CASE_SERIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}