create index halodb.idx_adr_patient_medical_hist_ak on
    halodb.gom_e2br3_d_7_1_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"686d6fcbe952e2c9aa22f165254d1da882f7d2e7","type":"INDEX","name":"IDX_ADR_PATIENT_MEDICAL_HIST_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_PATIENT_MEDICAL_HIST_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_7_1_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}