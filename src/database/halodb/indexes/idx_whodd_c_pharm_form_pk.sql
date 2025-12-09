create unique index halodb.idx_whodd_c_pharm_form_pk on
    halodb.whodd_c_pharm_form (
        whodd_c_pharm_form_id
    );


-- sqlcl_snapshot {"hash":"12b63d3688a40ac9ed49e0c979685b0abc5b2423","type":"INDEX","name":"IDX_WHODD_C_PHARM_FORM_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PHARM_FORM_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARM_FORM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_PHARM_FORM_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}