create index halodb.idx_whodd_c_unit_l_cd_lmd_e on
    halodb.whodd_c_unit_l_cd (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1446a9c3af3823d164a1f76951421c78de276f92","type":"INDEX","name":"IDX_WHODD_C_UNIT_L_CD_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_UNIT_L_CD_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_UNIT_L_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}