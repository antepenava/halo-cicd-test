create unique index halodb.idx_whodd_b_dsource_cd_id_pk on
    halodb.whodd_b_dsource_cd (
        whodd_b_dsource_cd_id
    );


-- sqlcl_snapshot {"hash":"c6c8e8d84549fe99a539533960ba0f89576c1495","type":"INDEX","name":"IDX_WHODD_B_DSOURCE_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_DSOURCE_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_DSOURCE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_DSOURCE_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}