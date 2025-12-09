create index halodb.idx_gom_e2br3_d_10_8_r_substance_last_modified_date on
    halodb.gom_e2br3_d_10_8_r_substance (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"f63932491bd61dc9a6fdf9bf24cbdd847e21793b","type":"INDEX","name":"IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_8_R_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}