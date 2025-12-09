create index halodb.idx_whodd_sdg_atc_preferred_cd_atc_lx_id_e on
    halodb.whodd_sdg_atc_preferred_cd (
        atc_lx_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"2ddb4b140914d55c246b5442d795d15cd2e1746b","type":"INDEX","name":"IDX_WHODD_SDG_ATC_PREFERRED_CD_ATC_LX_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_ATC_PREFERRED_CD_ATC_LX_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_ATC_PREFERRED_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ATC_LX_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}