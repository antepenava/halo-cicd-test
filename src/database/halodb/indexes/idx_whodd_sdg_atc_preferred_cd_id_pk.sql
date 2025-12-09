create unique index halodb.idx_whodd_sdg_atc_preferred_cd_id_pk on
    halodb.whodd_sdg_atc_preferred_cd (
        whodd_sdg_atc_preferred_cd_id
    );


-- sqlcl_snapshot {"hash":"dbfa19b50e7cc79ad430a72e65e8b00ec1b38021","type":"INDEX","name":"IDX_WHODD_SDG_ATC_PREFERRED_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_ATC_PREFERRED_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_ATC_PREFERRED_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_ATC_PREFERRED_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}