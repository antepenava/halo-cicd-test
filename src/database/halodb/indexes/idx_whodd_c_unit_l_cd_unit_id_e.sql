create index halodb.idx_whodd_c_unit_l_cd_unit_id_e on
    halodb.whodd_c_unit_l_cd (
        unit_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"06f68d1c314e10fe2bb3a53d18a28575a33795dc","type":"INDEX","name":"IDX_WHODD_C_UNIT_L_CD_UNIT_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_UNIT_L_CD_UNIT_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_UNIT_L_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UNIT_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}