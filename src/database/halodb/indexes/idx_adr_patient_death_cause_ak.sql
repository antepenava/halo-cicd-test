create index halodb.idx_adr_patient_death_cause_ak on
    halodb.gom_e2br3_d_9_2_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"36ab0a9e44f41c5eb884efed9f263fa0fc2a60e4","type":"INDEX","name":"IDX_ADR_PATIENT_DEATH_CAUSE_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_PATIENT_DEATH_CAUSE_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_9_2_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}