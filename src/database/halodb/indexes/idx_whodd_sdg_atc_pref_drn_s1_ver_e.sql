create index halodb.idx_whodd_sdg_atc_pref_drn_s1_ver_e on
    halodb.whodd_sdg_atc_preferred (
        drug_record_num,
        seq_num1,
        whodd_sdg_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"7fac01bf90d842e8cd7b5c1c421a27de9fcd7bda","type":"INDEX","name":"IDX_WHODD_SDG_ATC_PREF_DRN_S1_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_ATC_PREF_DRN_S1_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_ATC_PREFERRED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_RECORD_NUM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}