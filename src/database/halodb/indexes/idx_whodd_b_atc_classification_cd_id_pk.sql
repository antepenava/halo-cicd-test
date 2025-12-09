create unique index halodb.idx_whodd_b_atc_classification_cd_id_pk on
    halodb.whodd_b_atc_classification_cd (
        whodd_b_atc_classification_cd_id
    );


-- sqlcl_snapshot {"hash":"a3d095d52858b0f41b514fcb8a1dd0b8b7158178","type":"INDEX","name":"IDX_WHODD_B_ATC_CLASSIFICATION_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_CLASSIFICATION_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_CLASSIFICATION_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_ATC_CLASSIFICATION_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}