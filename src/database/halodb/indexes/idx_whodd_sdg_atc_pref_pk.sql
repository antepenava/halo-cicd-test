create unique index halodb.idx_whodd_sdg_atc_pref_pk on
    halodb.whodd_sdg_atc_preferred (
        whodd_sdg_atc_preferred_id
    );


-- sqlcl_snapshot {"hash":"34c749999a2159732fe84fd641d16c449e819b81","type":"INDEX","name":"IDX_WHODD_SDG_ATC_PREF_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_ATC_PREF_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_ATC_PREFERRED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_ATC_PREFERRED_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}