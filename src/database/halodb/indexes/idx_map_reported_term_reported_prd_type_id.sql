create index halodb.idx_map_reported_term_reported_prd_type_id on
    halodb.map_reported_term (
        reported_prd_type_id
    );


-- sqlcl_snapshot {"hash":"e00c0b6475d479e403fbfe0ef47b78eba40d9ad4","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_REPORTED_PRD_TYPE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_REPORTED_PRD_TYPE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REPORTED_PRD_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}