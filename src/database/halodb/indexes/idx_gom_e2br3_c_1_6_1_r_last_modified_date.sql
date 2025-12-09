create index halodb.idx_gom_e2br3_c_1_6_1_r_last_modified_date on
    halodb.gom_e2br3_c_1_6_1_r (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"2581daf988652c6eb8549fda46479b522a4579e5","type":"INDEX","name":"IDX_GOM_E2BR3_C_1_6_1_R_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_C_1_6_1_R_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_C_1_6_1_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}