create unique index halodb.idx_whodd_sdg_cd_id_pk on
    halodb.whodd_sdg_cd (
        whodd_sdg_cd_id
    );


-- sqlcl_snapshot {"hash":"22f5c7a2d296a3cdf885fffac9c3c344b93ed850","type":"INDEX","name":"IDX_WHODD_SDG_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}