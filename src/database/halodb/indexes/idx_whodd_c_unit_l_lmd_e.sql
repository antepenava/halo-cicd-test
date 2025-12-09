create index halodb.idx_whodd_c_unit_l_lmd_e on
    halodb.whodd_c_unit_l (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"cb424b6a395cd99795d2ad3986e7dcb5f4bb9e16","type":"INDEX","name":"IDX_WHODD_C_UNIT_L_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_UNIT_L_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_UNIT_L</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}