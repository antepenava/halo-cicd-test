create index halodb.idx_gom_e2br3_g_k_4_r_last_modified_date on
    halodb.gom_e2br3_g_k_4_r (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"ce6b23c4dd6ad6d52d0e3e8d2a2d464b4b9201c6","type":"INDEX","name":"IDX_GOM_E2BR3_G_K_4_R_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_G_K_4_R_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_4_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}