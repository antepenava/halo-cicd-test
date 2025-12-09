create index halodb.idx_whodd_b_atc_text_lmd_e on
    halodb.whodd_b_atc_text (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"90f622f914d9e5f6b3c13d1644e2924e3e1ea648","type":"INDEX","name":"IDX_WHODD_B_ATC_TEXT_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_TEXT_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_TEXT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}