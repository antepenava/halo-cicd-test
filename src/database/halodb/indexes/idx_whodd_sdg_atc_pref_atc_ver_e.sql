create index halodb.idx_whodd_sdg_atc_pref_atc_ver_e on
    halodb.whodd_sdg_atc_preferred (
        atc_lx_id,
        whodd_sdg_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"baabcff3f7755b75a3a497de30d03c797508af4a","type":"INDEX","name":"IDX_WHODD_SDG_ATC_PREF_ATC_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_ATC_PREF_ATC_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_ATC_PREFERRED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ATC_LX_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}