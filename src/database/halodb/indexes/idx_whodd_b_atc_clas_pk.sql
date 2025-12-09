create unique index halodb.idx_whodd_b_atc_clas_pk on
    halodb.whodd_b_atc_classification (
        whodd_b_atc_classification_id
    );


-- sqlcl_snapshot {"hash":"4175757e7a3fcb5ae3a5f0910561e0035f515099","type":"INDEX","name":"IDX_WHODD_B_ATC_CLAS_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_CLAS_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_CLASSIFICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_ATC_CLASSIFICATION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}