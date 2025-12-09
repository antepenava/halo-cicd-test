create index halodb.idx_adr_parent_medical_hist_ak on
    halodb.gom_e2br3_d_10_7_1_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"7cc97e5e2c0db4f891ea2c485bbde24069e147b9","type":"INDEX","name":"IDX_ADR_PARENT_MEDICAL_HIST_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_PARENT_MEDICAL_HIST_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_7_1_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}