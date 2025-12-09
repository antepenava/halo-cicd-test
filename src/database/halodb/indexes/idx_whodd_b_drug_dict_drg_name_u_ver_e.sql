create index halodb.idx_whodd_b_drug_dict_drg_name_u_ver_e on
    halodb.whodd_b_drug_dict ( upper(drug_name),
        whodd_b_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"8c94ffc0b72233424c5a05c011e61daa6d2a8706","type":"INDEX","name":"IDX_WHODD_B_DRUG_DICT_DRG_NAME_U_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_DRUG_DICT_DRG_NAME_U_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_DRUG_DICT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"DRUG_NAME\")</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}