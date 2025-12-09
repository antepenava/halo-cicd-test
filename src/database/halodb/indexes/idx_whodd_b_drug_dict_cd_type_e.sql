create index halodb.idx_whodd_b_drug_dict_cd_type_e on
    halodb.whodd_b_drug_dict_cd (
        cd_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c92c6f3aa957979baf9a4bb7062ea0e87adb2c28","type":"INDEX","name":"IDX_WHODD_B_DRUG_DICT_CD_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_DRUG_DICT_CD_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_DRUG_DICT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CD_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}