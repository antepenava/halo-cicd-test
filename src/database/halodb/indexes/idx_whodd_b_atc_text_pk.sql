create unique index halodb.idx_whodd_b_atc_text_pk on
    halodb.whodd_b_atc_text (
        whodd_b_atc_text_id
    );


-- sqlcl_snapshot {"hash":"fc2a8a650ee256877945fca845ce86826c48d3e9","type":"INDEX","name":"IDX_WHODD_B_ATC_TEXT_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_TEXT_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_TEXT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_ATC_TEXT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}