create index halodb.idx_gom_e2br3_d_10_7_1_r_last_modified_date on
    halodb.gom_e2br3_d_10_7_1_r (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"ad088e421dea3bb85c48c3283e5d72bc13a01238","type":"INDEX","name":"IDX_GOM_E2BR3_D_10_7_1_R_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_10_7_1_R_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_7_1_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}