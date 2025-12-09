create index halodb.idx_gom_e2br3_d_8_r_last_modified_date on
    halodb.gom_e2br3_d_8_r (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"4f11f0c1ca7f23a2361d32cd6bd97fd01ee8c1e4","type":"INDEX","name":"IDX_GOM_E2BR3_D_8_R_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_8_R_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_8_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}